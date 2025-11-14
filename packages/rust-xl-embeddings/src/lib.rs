//! # Rust XL Embeddings Engine
//!
//! A high-performance embeddings engine built with Rust, providing:
//! - Vector similarity search with HNSW indexing
//! - Memory-efficient embeddings storage and retrieval
//! - Support for various embedding models and providers
//! - Batch processing and parallel computation
//! - Quantization and compression for large-scale deployments
//!
//! ## Features
//!
//! - **High Performance**: Built with Candle for GPU acceleration
//! - **Vector Search**: HNSW indexing for fast similarity search
//! - **Scalable**: Memory-efficient storage and retrieval
//! - **Extensible**: Easy integration with different embedding models
//! - **Production Ready**: Designed for production workloads
//!
//! ## Quick Start
//!
//! ```rust
//! use rust_xl_embeddings::{EmbeddingEngine, SearchConfig};
//!
//! let mut engine = EmbeddingEngine::new()?;
//! engine.add_documents_from_dir("data/documents/")?;
//!
//! let query_embedding = engine.embed("search query")?;
//! let results = engine.search(&query_embedding, 10)?;
//! ```
//!
//! ## Supported Models
//!
//! - Sentence Transformers
//! - Word2Vec embeddings
//! - Custom embedding models
//! - Remote API integration (OpenAI, Cohere, etc.)
//!
//! ## Example
//!
//! ```rust
//! use rust_xl_embeddings::prelude::*;
//!
//! # Initialize embedding engine
//! let mut engine = EmbeddingEngine::new()?;
//!
//! # Configure search
//! let search_config = SearchConfig {
//!     top_k: 10,
//!     similarity_threshold: 0.7,
//!     normalize: true,
//! };
//!
//! # Add documents
//! let documents = vec![
//!     Document::new(1, "Rust programming language", "Rust is a systems programming language..."),
//!     Document::new(2, "Machine learning", "ML involves training algorithms..."),
//! ];
//!
//! engine.add_documents(documents)?;
//!
//! # Generate embeddings
//! println!("⚡ Generating embeddings...");
//! engine.generate_embeddings()?;
//!
//! # Perform search
//! let query = "programming in rust";
//! let embedding = engine.embed(query)?;
//! let results = engine.search(&embedding, 5)?;
//!
//! println!("🔍 Results for '{}':", query);
//! for result in results {
//!     println!("  {}. {} (score: {:.4})", result.id, result.title, result.score);
//! }
//! ```

pub mod embeddings;
pub mod models;
pub mod quantization;
pub mod search;
pub mod storage;
pub mod utils;

pub use embeddings::{EmbeddingEngine, EmbeddingConfig};
pub use models::{Document, DocumentMetadata};
pub mod prelude;

// Re-export commonly used types
pub use search::{VectorSearch, SearchResult, SearchConfig};
pub use storage::VectorStore;