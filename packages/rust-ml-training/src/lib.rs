//! # Rust ML Training Framework
//!
//! A high-performance machine learning training framework built with Rust,
//! providing GPU acceleration, distributed training capabilities, and model optimization.
//!
//! ## Features
//!
//! - **GPU Acceleration**: CUDA support through Candle
//! - **Distributed Training**: Multi-node training capabilities
//! - **Model Optimization**: Advanced optimization techniques
//! - **Extensible**: Easy to add new models and training strategies
//! - **Production Ready**: Built for production workloads
//!
//! ## Quick Start
//!
//! ```rust
//! use rust_ml_training::{Trainer, Model, Dataset};
//!
//! let model = Model::new(/* config */)?;
//! let dataset = Dataset::load("data/")?;
//! let trainer = Trainer::new(/* config */);
//! trainer.train(model, dataset)?;
//! ```
//!
//! ## Example
//!
//! ```rust
//! use anyhow::Result;
//! use rust_ml_training::prelude::*;
//!
//! fn main() -> Result<()> {
//!     // Load dataset
//! let dataset = Dataset::new("data/")?.load()?;
//!
//!     // Create model
//!     let mut model = Model::new(784, vec![256, 128, 64], 10)?;
//!
//!     // Setup trainer
//!     let trainer = Trainer::new(TrainingConfig {
//!         epochs: 100,
//!         batch_size: 32,
//!         learning_rate: 0.001,
//!         validation_split: 0.2,
//!     });
//!
//!     // Train model
//!     let history = trainer.train(&mut model, &dataset)?;
//!
//!     println!("Final accuracy: {:.4}%", history.final_accuracy * 100.0);
//!
//!     Ok(())
//! }
//! ```

pub mod data;
pub mod models;
pub mod training;
pub mod tokenizers;
pub mod embeddings;
pub mod utils;
pub mod prelude;

#[cfg(test)]
mod tests;

// Re-export commonly used types
pub use data::{Dataset, DataSplitter};
pub use models::{Model, ModelConfig};
pub use training::{Trainer, TrainingConfig, TrainingHistory};
pub use tokenizers::Tokenizer;
pub use utils::{Result, Error};