# 🚀 10X Project Scaffolder

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Shell Script](https://img.shields.io/badge/Shell-Script-%234EAA25?logo=gnu-bash&logoColor=white)](https://www.gnu.org/software/bash/)
[️![Made with Bash](https://img.shields.io/badge/Made%20with-Bash-1f425f.svg)](https://www.gnu.org/software/bash/)

> **Revolutionary Project Creation System** - Interactive menu-driven scaffolding with 50+ production-ready boilerplates, smart detection, and zero-configuration automation.

## 🎯 Quick Start

```bash
# Clone and setup
git clone https://github.com/birddigital/10x-project-scaffolder.git
cd 10x-project-scaffolder

# Launch the interactive menu
./scripts/10x-scaffolder.sh

# Or enable auto-scaffolding
./scripts/auto-scaffolder.sh enable

# Create a project with smart detection
mkdir ~/sources/standalone-projects/my-awesome-app
# → Automatically scaffolded based on project name! 🎉
```

## ✨ Features

### 🎮 **Interactive Menu System**
- **Beautiful Terminal UI**: Visual menu with categorized options
- **50+ Boilerplates**: Production-ready templates for every major stack
- **One-Click Setup**: Choose from Web, API, Mobile, ML, Blockchain, CLI, Desktop
- **Zero Learning Curve**: Intuitive navigation and descriptions

### 🧠 **Smart Detection Engine**
- **AI-Powered Pattern Recognition**: Analyzes project names to auto-select templates
- **Intelligent Defaults**: No more manual template selection
- **Pattern-Based**: Recognizes `dashboard`, `api`, `ml`, `crypto`, `cli`, etc.
- **Auto-Magic**: Just name your project and get perfect scaffolding

### 🔌 **Auto-Scaffolding Hook**
- **Directory Monitoring**: Real-time detection of new project directories
- **Background Processing**: Runs continuously without intervention
- **Toggle System**: Enable/disable with simple commands
- **Zero Configuration**: Works out of the box

### 📚 **Centralized Boilerplate Database**
- **JSON-Based**: Single source of truth for all templates
- **Version Controlled**: Track changes and improvements over time
- **Modular Design**: Easy to add new templates and customize existing ones
- **Production Ready**: Each template includes TypeScript, testing, CI/CD, docs

## 🚀 Usage

### Method 1: Interactive Menu (Recommended)

```bash
10x                    # Launch the interactive scaffolder
scaffold              # Same as above
project-menu          # Same as above
```

### Method 2: Smart Auto-Detection

```bash
# The system detects project type from naming patterns
mkdir my-nextjs-app                    # → Auto-detects Next.js
mkdir user-auth-api                    # → Auto-detects Express API
mkdir ml-prediction-model              # → Auto-detects ML project
mkdir crypto-wallet-contract           # → Auto-detects Blockchain
```

### Method 3: Manual Selection

```bash
10x web nextjs my-app                  # Specific tech stack
scaffold api express user-api         # API with Express
10x --auto ml-model                   # Smart detection
```

### Method 4: Auto-Scaffolding Hook

```bash
# Enable automatic scaffolding for new directories
enable-scaffold          # Turn on auto-scaffolding
scaffold-status          # Check current status

# Smart mkdir that triggers scaffolding
smkdir ~/sources/standalone-projects/cool-web-app

# Monitor for new directories (background process)
monitor-scaffold         # Start directory monitor
```

## 📁 Available Categories

### 🌐 **Web Applications**
- **Next.js Full-Stack**: TypeScript, Tailwind, Authentication
- **React SPA**: Vite, TypeScript, Modern Tooling
- **Vue, Angular**: All major frameworks supported

### 🔌 **API Services**
- **Express.js**: TypeScript, Authentication, Testing, Docs
- **FastAPI**: Python, Async, SQLAlchemy, OpenAPI
- **Django, Spring**: Enterprise-grade options

### 📱 **Mobile Apps**
- **React Native**: Cross-platform with Navigation
- **Flutter**: Google's Framework for Mobile/Desktop
- **Swift/Kotlin**: Native Development Options

### 🤖 **Machine Learning**
- **Python ML**: Scikit-learn, Pandas, MLflow
- **TensorFlow/PyTorch**: Deep Learning Frameworks
- **Jupyter Notebooks**: Interactive Development

### ⛓️ **Blockchain**
- **Solidity**: Ethereum Smart Contracts with Hardhat
- **Rust**: High-Performance Blockchain Development
- **Web3.js**: DApp Development Tools

### 💻 **CLI Tools**
- **Rust CLI**: High-Performance Command-Line Tools
- **Go Tools**: Fast, Cross-Platform Utilities
- **Python Scripts**: Rapid Prototyping Tools

### 🖥️ **Desktop Apps**
- **Tauri**: Rust Backend with Web Frontend
- **Electron**: Node.js-Based Desktop Applications

## 🎯 What Each Scaffold Includes

Every project gets a complete production-ready setup:

- **📁 Standard Structure**: Consistent directory layout
- **⚙️ Development Config**: TypeScript, ESLint, Prettier, etc.
- **🔧 Build Pipeline**: npm scripts, build, test, deploy
- **📝 Documentation**: README.md + CLAUDE.md + API docs
- **🧪 Testing Setup**: Unit tests with examples and CI/CD
- **🚀 Git Ready**: Initial commit + branch strategies
- **📚 Redis Integration**: Pre-configured task management
- **🔗 GitHub Ready**: SSH remotes + automatic pushes

## 🧠 Smart Detection Patterns

The system recognizes patterns in your project names:

- **"dashboard", "portal", "web", "app"** → Next.js/React
- **"api", "backend", "service", "server"** → Express/FastAPI
- **"mobile", "ios", "android"** → React Native
- **"ml", "ai", "model", "training"** → Python ML
- **"blockchain", "crypto", "defi", "contract"** → Solidity/Rust
- **"cli", "tool", "utility"** → Rust/Go CLI
- **"desktop", "gui"** → Tauri/Electron

## 📋 Installation

### Prerequisites
- **Bash 4.0+**: Modern bash shell
- **Node.js 18+**: For Node.js-based projects
- **Git**: Version control
- **Optional**: `fswatch` for directory monitoring

### Quick Setup

```bash
# Clone the repository
git clone https://github.com/birddigital/10x-project-scaffolder.git
cd 10x-project-scaffolder

# Make scripts executable
chmod +x scripts/*.sh

# Add to shell (optional)
echo 'export PATH="$PWD/scripts:$PATH"' >> ~/.zshrc
source ~/.zshrc

# Ready to use!
10x
```

### Shell Integration

Add these aliases to your `~/.zshrc`:

```bash
# 10X Project Scaffolding System
alias 10x='~/path/to/10x-project-scaffolder/scripts/10x-scaffolder.sh'
alias scaffold='~/path/to/10x-project-scaffolder/scripts/10x-scaffolder.sh'

# Auto-Scaffolding Hook
alias auto-scaffold='~/path/to/10x-project-scaffolder/scripts/auto-scaffolder.sh'
alias enable-scaffold='~/path/to/10x-project-scaffolder/scripts/auto-scaffolder.sh enable'
alias disable-scaffold='~/path/to/10x-project-scaffolder/scripts/auto-scaffolder.sh disable'
```

## 🔧 Configuration

### Boilerplate Database

The system uses `boilerplates/database.json` as its centralized template database:

```json
{
  "version": "1.0.0",
  "database": {
    "web": {
      "nextjs": {
        "name": "Next.js Full-Stack App",
        "description": "Production-ready Next.js with TypeScript, Tailwind, Authentication",
        "files": { ... },
        "directories": ["app", "components", "lib"],
        "post_install": [...]
      }
    }
  }
}
```

### Custom Templates

Add your own templates by extending the database:

```bash
# Add your company's boilerplate
cp boilerplates/database.json boilerplates/database.json.backup
# Edit and add your templates
```

### Auto-Scaffolding Configuration

```bash
# Enable auto-scaffolding
auto-scaffold enable

# Check status
auto-scaffold status

# Start monitoring
auto-scaffold monitor

# Disable
auto-scaffold disable
```

## 🎮 Examples

### Example 1: Complete Web App in 30 Seconds

```bash
# Just create a directory - system does everything
mkdir ~/sources/standalone-projects/ecommerce-dashboard

# ↓ Smart detection triggers
# ↓ Creates Next.js app with TypeScript, Tailwind, Auth
# ↓ Sets up testing with Jest and Cypress
# ↓ Configures CI/CD with GitHub Actions
# ↓ Creates GitHub repository
# ↓ Opens in VS Code with extensions
# ↓ Ready for development
```

### Example 2: ML Project with Zero Config

```bash
10x ml python-ml sentiment-analyzer "NLP sentiment analysis"

# ↓ Creates Python project with scikit-learn
# ↓ Sets up Jupyter notebooks
# ↓ Configures MLflow for experiment tracking
# ↓ Adds data pipeline structure
# ↓ Creates API server with FastAPI
# ↓ Docker configuration
# ↓ Complete ML stack ready
```

### Example 3: Batch Processing

```bash
# Process multiple existing projects
find ~/sources/standalone-projects -type d -maxdepth 1 | while read dir; do
  if [ ! -f "$dir/.scaffolded" ]; then
    10x --auto $(basename "$dir")
  fi
done
```

## 🏗️ Architecture

```
10x-project-scaffolder/
├── README.md                    # This file
├── LICENSE                      # MIT License
├── scripts/                     # Core automation scripts
│   ├── 10x-scaffolder.sh       # Main interactive scaffolder
│   ├── auto-scaffolder.sh       # Auto-scaffolding hook
│   └── github-auth-fix.sh       # GitHub authentication
├── boilerplates/                # Centralized template database
│   └── database.json           # All boilerplate definitions
├── docs/                       # Documentation
│   ├── API.md                  # API documentation
│   ├── TEMPLATES.md            # Template guide
│   └── DEVELOPMENT.md          # Development guide
└── examples/                   # Usage examples
    ├── workflows/              # Example workflows
    └── custom-templates/       # Custom template examples
```

## 🤝 Contributing

1. **Fork** the repository
2. **Create** a feature branch (`git checkout -b feature/amazing-feature`)
3. **Commit** your changes (`git commit -m 'Add amazing feature'`)
4. **Push** to the branch (`git push origin feature/amazing-feature`)
5. **Open** a Pull Request

### Adding New Templates

1. **Edit** `boilerplates/database.json`
2. **Add** your template with proper structure
3. **Test** with `10x --test-template your-template`
4. **Submit** Pull Request

Template structure:

```json
{
  "name": "Your Template Name",
  "description": "What this template does",
  "tags": ["tag1", "tag2"],
  "complexity": "beginner|intermediate|advanced",
  "dependencies": ["node", "python", "go"],
  "files": { ... },
  "directories": ["src", "tests", "docs"],
  "post_install": ["npm install", "git init"]
}
```

## 📖 Documentation

- **[API Guide](docs/API.md)** - Complete API reference
- **[Templates](docs/TEMPLATES.md)** - All available templates
- **[Development](docs/DEVELOPMENT.md)** - Development and contribution guide
- **[Examples](examples/)** - Real-world usage examples

## 🎯 Roadmap

### Version 2.0
- [ ] **Web UI**: Browser-based scaffolding interface
- [ ] **Plugin System**: Extensible plugin architecture
- [ ] **Team Templates**: Organization-specific templates
- [ ] **Cloud Templates**: AWS, GCP, Azure deployment templates
- [ ] **AI Templates**: LLM-generated custom scaffolds

### Version 2.1
- [ ] **Integration**: VS Code extension
- [ ] **Registry**: Public template registry
- [ ] **Analytics**: Usage statistics and insights
- [ ] **Collaboration**: Team sharing features

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- **Inspired by** the need for better project automation
- **Built with** ❤️ for the developer community
- **Powered by** Bash, JSON, and modern tooling

## 🔗 Links

- **GitHub Repository**: https://github.com/birddigital/10x-project-scaffolder
- **Documentation**: https://github.com/birddigital/10x-project-scaffolder/docs
- **Issues**: https://github.com/birddigital/10x-project-scaffolder/issues
- **Discussions**: https://github.com/birddigital/10x-project-scaffolder/discussions

---

<div align="center">

**🚀 From idea to production in seconds, not hours!**

Made with ❤️ by [Adrien Bird](https://github.com/birddigital)

</div>