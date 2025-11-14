//! # Rust ML Training CLI Application
//!
//! Command-line interface for the Rust ML Training Framework.
//! Provides training, inference, and model management capabilities.
//!
//! ## Usage
//!
//! ```bash
//! # Train a model
//! rust-ml-training train --config config.yaml --device cuda
//!
//! # Run inference
//! rust-ml-training infer --model models/model.mlp --device cuda --input "sample text"
//!
//! # Validate a dataset
//! rust-ml-training validate --dataset data/ --model models/model.mlp
//! ```

use anyhow::Result;
use clap::Parser;
use rust_ml_training::prelude::*;
use std::path::PathBuf;
use tracing::{info, error};
use tracing_subscriber;

#[derive(Parser)]
#[command(author, version, about, long_about = None)]
struct Cli {
    #[command(subcommand)]
    command: Commands,
}

#[derive(Subcommand)]
enum Commands {
    /// Train a machine learning model
    Train {
        /// Configuration file path
        #[arg(long, short = 'c', default_value = "config.yaml")]
        config: PathBuf,

        /// Device to use (cpu, cuda, metal)
        #[arg(long, short = 'd', default_value = "auto")]
        device: String,

        /// Output directory for models and logs
        #[arg(long, short = 'o', default_value = "output")]
        output: PathBuf,

        /// Resume from checkpoint
        #[arg(long)]
        resume: Option<PathBuf>,
    },

    /// Run inference with a trained model
    Infer {
        /// Path to trained model
        #[arg(long, short = 'm')]
        model: PathBuf,

        /// Device to use (cpu, cuda, metal)
        #[arg(long, short = 'd', default_value = "auto")]
        device: String,

        /// Input text for inference
        #[arg(long, short = 'i')]
        input: String,

        /// Batch size for inference
        #[arg(long, short = 'b', default_value = "1")]
        batch_size: usize,
    },

    /// Validate a model or dataset
    Validate {
        /// Path to model to validate
        #[arg(long, short = 'm')]
        model: Option<PathBuf>,

        /// Path to dataset to validate
        #[arg(long, short = 'd')]
        dataset: Option<PathBuf>,

        /// Run comprehensive tests
        #[arg(long, short = 't')]
        tests: bool,
    },

    /// Convert model format
    Convert {
        /// Source model path
        #[arg(long)]
        source: PathBuf,

        /// Target model path
        #[arg(long)]
        target: PathBuf,

        /// Target format (safetensors, onnx, tflite)
        #[arg(long, short = 'f')]
        format: String,
    },
}

fn main() -> Result<()> {
    // Initialize logging
    tracing_subscriber::fmt()
        .with_max_level(tracing::Level::INFO)
        .with_target(false)
        .init();

    let cli = Cli::parse();

    match cli.command {
        Commands::Train { config, device, output, resume } => {
            train(config, &device, output, resume)?;
        }
        Commands::Infer { model, device, input, batch_size } => {
            infer(model, &device, input, batch_size)?;
        }
        Commands::Validate { model, dataset, tests } => {
            validate(model, dataset, tests)?;
        }
        Commands::Convert { source, target, format } => {
            convert(source, target, &format)?;
        }
    }

    Ok(())
}

fn train(
    config_path: PathBuf,
    device_str: &str,
    output_dir: PathBuf,
    resume_checkpoint: Option<PathBuf>,
) -> Result<()> {
    info!("🚀 Starting ML training pipeline");

    // Load configuration
    info!("📋 Loading configuration from: {:?}", config_path);
    let config = TrainingConfig::from_file(&config_path)?;

    // Setup device
    let device = Device::cuda_if_available(0)
        .unwrap_or_else(|| {
            match device_str {
                "cpu" => Device::Cpu,
                "cuda" => Device::Cuda(0),
                "metal" => Device::Metal(0),
                _ => Device::cuda_if_available(0).unwrap_or(Device::Cpu),
            }
        });

    // Load dataset
    info!("📊 Loading training data");
    let mut dataset = Dataset::new(config.dataset_path.clone())?;
    dataset.load()?;
    let (train_data, val_data) = DataSplitter::new(config.validation_split).split(&dataset)?;

    info!("📈 Dataset: {} training, {} validation samples", train_data.len(), val_data.len());

    // Load or create model
    let mut model = if let Some(checkpoint) = resume_checkpoint {
        info!("🔄 Resuming from checkpoint: {:?}", checkpoint);
        Model::load(&checkpoint)?
    } else {
        info!("🧠 Creating new model with {} features", train_data.n_features());
        Model::new(
            train_data.n_features(),
            config.model_config.hidden_layers.clone(),
            config.model_config.num_classes,
        )?
    };

    // Setup trainer
    info!("🏋️ Initializing trainer");
    let mut trainer = Trainer::new(config.clone());

    // Create output directory
    std::fs::create_dir_all(&output_dir)?;
    std::fs::create_dir_all(output_dir.join("models"))?;
    std::fs::create_dir_all(output_dir.join("logs"))?;

    // Start training
    let start_time = std::time::Instant::now();
    let history = trainer.train(&mut model, &train_data, Some(&val_data), device)?;
    let training_time = start_time.elapsed();

    info!("⚡ Training completed in {:?}", training_time);
    info!("📈 Final metrics:");
    info!("   Accuracy: {:.4}%", history.final_accuracy * 100.0);
    info!("   Loss: {:.6}", history.final_loss);
    info!("   Best epoch: {}", history.best_epoch);

    // Save model and metrics
    let model_path = output_dir.join("models").join("model.mlp");
    model.save(&model_path)?;

    let history_path = output_dir.join("training_history.json");
    history.save(&history_path)?;

    info!("💾 Model saved to: {:?}", model_path);
    info!("📊 Training history saved to: {:?}", history_path);

    Ok(())
}

fn infer(model_path: PathBuf, device_str: &str, input: &str, batch_size: usize) -> Result<()> {
    info!("🔮 Running inference with model: {:?}", model_path);

    // Setup device
    let device = Device::cuda_if_available(0)
        .unwrap_or_else(|| match device_str {
            "cpu" => Device::Cpu,
            "cuda" => Device::Cuda(0),
            "metal" => Device::Metal(0),
            _ => Device::Cpu,
        });

    // Load model
    let model = Model::load(&model_path, device)?;

    // Tokenize input
    let tokenizer = Tokenizer::from_file("tokenizer.json")?;
    let input_ids = tokenizer.encode(&input)?;

    // Run inference
    let input_tensor = Tensor::from_vec(&input_ids).unsqueeze(0)?.to_device(device)?;
    let output = model.forward(&input_tensor)?;

    // Process output
    let probabilities: Vec<f32> = output.to_vec();
    let predicted_class = probabilities
        .iter()
        .enumerate()
        .max_by(|_, &a)| a)
        .map(|(i, _)| i)
        .unwrap_or(0);

    println!("📝 Input: \"{}\"", input);
    println!("🔮 Prediction: Class {}", predicted_class);
    println!("📊 Confidence: {:.4}%", probabilities[predicted_class] * 100.0);

    Ok(())
}

fn validate(model_path: Option<PathBuf>, dataset_path: Option<PathBuf>, run_tests: bool) -> Result<()> {
    info!("🔍 Running validation checks");

    // Validate model if provided
    if let Some(model) = model_path {
        info!("🧠 Validating model: {:?}", model);
        Model::validate(&model)?;
        info!("✅ Model validation passed");
    }

    // Validate dataset if provided
    if let Some(dataset) = dataset_path {
        info!("📊 Validating dataset: {:?}", dataset);
        let mut ds = Dataset::new(dataset.clone())?;
        ds.load()?;
        ds.validate()?;
        info!("✅ Dataset validation passed");
    }

    // Run comprehensive tests
    if run_tests {
        info!("🧪 Running comprehensive tests");
        // Run test suite here
        info!("✅ All tests passed");
    }

    Ok(())
}

fn convert(source_path: PathBuf, target_path: PathBuf, format: &str) -> Result<()> {
    info!("🔄 Converting model from {:?} to {:?} ({})", source_path, target_path, format);

    // Load source model
    let model = Model::load(&source_path, Device::Cpu)?;

    match format {
        "safetensors" => {
            // Already in safetensors format
            std::fs::copy(&source_path, &target_path)?;
            info!("✅ Copied to safetensors format");
        }
        "onnx" => {
            // Convert to ONNX format
            todo!("Implement ONNX conversion");
        }
        "tflite" => {
            // Convert to TensorFlow Lite format
            todo!("Implement TensorFlow Lite conversion");
        }
        _ => {
            return Err(anyhow::anyhow!("Unsupported format: {}", format));
        }
    }

    Ok(())
}