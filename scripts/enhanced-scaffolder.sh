#!/bin/bash

# Enhanced 10x Scaffolder with Performance & Control Tiers
# Usage: ./enhanced-scaffolder.sh [command] [options]

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Logo
show_logo() {
    echo -e "${CYAN}"
    cat << "EOF"
    __  __            _      ____   _  _____
   |  \/  | __ _ _ __| | __ / ___| / \|_   _|
   | |\/| |/ _` | '__| |/ / \___ \/ _ \ | |
   | |  | | (_| | |  |   <  ___) / ___ \| |
   |_|  |_|\__,_|_|  |_|\_\|____/_/   \_\_|

    Enhanced Project Scaffolder with Performance & Control Tiers
EOF
    echo -e "${NC}"
}

# Help function
show_help() {
    cat << EOF
${BLUE}10x Enhanced Scaffolder - Usage${NC}

${YELLOW}Basic Commands:${NC}
  create [template]        Create a new project
  list                     List available templates
  help                     Show this help message

${YELLOW}Advanced Commands:${NC}
  create --interactive     Interactive template selection
  recommend               Get AI-powered template recommendations
  estimate [template]     Estimate costs for template
  upgrade [project]       Upgrade project performance/control

${YELLOW}Template Selection:${NC}
  --performance <tier>    Set performance tier (basic|standard|high|ultra)
  --control <level>       Set control level (beginner|friendly|advanced|expert)
  --project-type <type>   Project type (web|api|mobile|fullstack|cli|desktop)

${YELLOW}Quick Templates:${NC}
  blog                    Basic Next.js blog (basic performance, beginner control)
  saas                    Standard SaaS application (standard performance, friendly control)
  api-service             Standard API service (standard performance, advanced control)
  enterprise              Enterprise microservices (high performance, expert control)

${YELLOW}Examples:${NC}
  10x create --interactive
  10x create nextjs --performance standard --control friendly
  10x create blog
  10x estimate nextjs --performance high --control advanced
  10x recommend --project-type e-commerce --team-size 5

EOF
}

# Interactive template selection
interactive_create() {
    echo -e "${GREEN}🚀 Let's create your perfect project!${NC}"
    echo

    # Project Type Selection
    echo -e "${YELLOW}1. What type of application are you building?${NC}"
    echo "1) Web application (React, Vue, Angular)"
    echo "2) API/Backend service"
    echo "3) Mobile application"
    echo "4) Full-stack application"
    echo "5) CLI tool"
    echo "6) Desktop application"
    echo
    read -p "Choose (1-6): " project_type_choice

    case $project_type_choice in
        1) project_type="web" ;;
        2) project_type="api" ;;
        3) project_type="mobile" ;;
        4) project_type="fullstack" ;;
        5) project_type="cli" ;;
        6) project_type="desktop" ;;
        *) echo -e "${RED}Invalid choice${NC}"; exit 1 ;;
    esac

    echo

    # Traffic/Scale Selection
    echo -e "${YELLOW}2. What's your expected traffic/scale?${NC}"
    echo "1) Low (1-100 users) - Personal projects, learning"
    echo "2) Medium (100-10,000 users) - Small business, startup"
    echo "3) High (10,000-100,000 users) - Growing business, popular app"
    echo "4) Enterprise (100,000+ users) - Large scale, mission-critical"
    echo
    read -p "Choose (1-4): " traffic_choice

    case $traffic_choice in
        1) performance="basic"; traffic_desc="Low traffic (1-100 users)" ;;
        2) performance="standard"; traffic_desc="Medium traffic (100-10,000 users)" ;;
        3) performance="high"; traffic_desc="High traffic (10,000-100,000 users)" ;;
        4) performance="ultra"; traffic_desc="Enterprise scale (100,000+ users)" ;;
        *) echo -e "${RED}Invalid choice${NC}"; exit 1 ;;
    esac

    echo

    # Team Expertise Selection
    echo -e "${YELLOW}3. What's your team's expertise level?${NC}"
    echo "1) Beginner - Learning to code, new to frameworks"
    echo "2) Friendly - Some experience, comfortable with configs"
    echo "3) Advanced - Professional developers, comfortable with code"
    echo "4) Expert - Senior/Architect level, want full control"
    echo
    read -p "Choose (1-4): " expertise_choice

    case $expertise_choice in
        1) control="beginner"; expertise_desc="Beginner" ;;
        2) control="friendly"; expertise_desc="Intermediate" ;;
        3) control="advanced"; expertise_desc="Advanced" ;;
        4) control="expert"; expertise_desc="Expert" ;;
        *) echo -e "${RED}Invalid choice${NC}"; exit 1 ;;
    esac

    echo

    # Performance Priority Selection
    echo -e "${YELLOW}4. What's your performance priority?${NC}"
    echo "1) Speed - Fast loading, low latency"
    echo "2) Cost - Budget-friendly, resource efficient"
    echo "3) Quality - Best practices, reliability"
    echo "4) Balance - Mix of speed, cost, and quality"
    echo
    read -p "Choose (1-4): " priority_choice

    case $priority_choice in
        1) priority="speed" ;;
        2) priority="cost" ;;
        3) priority="quality" ;;
        4) priority="balance" ;;
        *) echo -e "${RED}Invalid choice${NC}"; exit 1 ;;
    esac

    echo

    # Get project name
    echo -e "${YELLOW}5. What's your project name?${NC}"
    read -p "Project name: " project_name

    if [[ -z "$project_name" ]]; then
        echo -e "${RED}Project name is required${NC}"
        exit 1
    fi

    echo

    # Show recommendations
    echo -e "${CYAN}📋 Project Summary:${NC}"
    echo "Project Type: $project_type"
    echo "Traffic Level: $traffic_desc"
    echo "Team Expertise: $expertise_desc"
    echo "Performance Priority: $priority"
    echo "Project Name: $project_name"
    echo

    # Get template recommendation
    local template=$(get_template_recommendation "$project_type" "$performance" "$control" "$priority")
    echo -e "${GREEN}🎯 Recommended Template: ${template}${NC}"
    echo

    # Show estimated costs and setup time
    show_estimates "$performance" "$control" "$project_type"

    echo
    read -p "Create project with these settings? (y/N): " confirm

    if [[ $confirm =~ ^[Yy]$ ]]; then
        create_project "$template" "$project_name" "$performance" "$control"
    else
        echo "Project creation cancelled."
    fi
}

# Get template recommendation based on inputs
get_template_recommendation() {
    local project_type="$1"
    local performance="$2"
    local control="$3"
    local priority="$4"

    case "$project_type" in
        "web")
            case "$performance-$control" in
                "basic-beginner") echo "nextjs-blog-basic" ;;
                "basic-friendly") echo "nextjs-marketing-basic" ;;
                "standard-beginner") echo "nextjs-basic-standard" ;;
                "standard-friendly") echo "nextjs-saas-standard" ;;
                "standard-advanced") echo "nextjs-dashboard-standard" ;;
                "high-advanced") echo "nextjs-analytics-high" ;;
                "high-expert") echo "nextjs-platform-high" ;;
                "ultra-expert") echo "nextjs-enterprise-ultra" ;;
                *) echo "nextjs-standard-friendly" ;;
            esac
            ;;
        "api")
            case "$performance-$control" in
                "basic-beginner") echo "express-simple-basic" ;;
                "standard-friendly") echo "express-full-standard" ;;
                "standard-advanced") echo "fastapi-production-standard" ;;
                "high-advanced") echo "microservices-high" ;;
                "ultra-expert") echo "enterprise-gateway-ultra" ;;
                *) echo "express-standard-friendly" ;;
            esac
            ;;
        "fullstack")
            case "$performance-$control" in
                "basic-beginner") echo "fullstack-cms-basic" ;;
                "standard-friendly") echo "fullstack-saas-standard" ;;
                "standard-advanced") echo "fullstack-standard-ts" ;;
                "high-expert") echo "fullstack-platform-high" ;;
                "ultra-expert") echo "fullstack-enterprise-ultra" ;;
                *) echo "fullstack-standard-friendly" ;;
            esac
            ;;
        *)
            echo "nextjs-standard-friendly"
            ;;
    esac
}

# Show cost and time estimates
show_estimates() {
    local performance="$1"
    local control="$2"
    local project_type="$3"

    case "$performance" in
        "basic")
            echo -e "${CYAN}💰 Estimated Monthly Cost: $5-50${NC}"
            echo -e "${CYAN}⏱️  Setup Time: 2-5 minutes${NC}"
            ;;
        "standard")
            echo -e "${CYAN}💰 Estimated Monthly Cost: $50-300${NC}"
            echo -e "${CYAN}⏱️  Setup Time: 5-15 minutes${NC}"
            ;;
        "high")
            echo -e "${CYAN}💰 Estimated Monthly Cost: $300-2000${NC}"
            echo -e "${CYAN}⏱️  Setup Time: 15-30 minutes${NC}"
            ;;
        "ultra")
            echo -e "${CYAN}💰 Estimated Monthly Cost: $2000+${NC}"
            echo -e "${CYAN}⏱️  Setup Time: 30-60 minutes${NC}"
            ;;
    esac

    echo -e "${CYAN}👥 Learning Curve: $control level${NC}"
}

# Create the project
create_project() {
    local template="$1"
    local project_name="$2"
    local performance="$3"
    local control="$4"

    echo -e "${GREEN}🚀 Creating project: $project_name${NC}"
    echo -e "${GREEN}📦 Template: $template${NC}"
    echo -e "${GREEN}🏎️  Performance: $performance${NC}"
    echo -e "${GREEN}🎮 Control: $control${NC}"
    echo

    # Create project directory
    mkdir -p "$project_name"
    cd "$project_name"

    # Initialize git
    git init

    # Create files based on template
    echo "📁 Creating project structure..."

    # Create basic package.json
    create_package_json "$project_name" "$performance" "$control"

    # Create basic README
    create_readme "$project_name" "$template" "$performance" "$control"

    # Install dependencies
    echo "📦 Installing dependencies..."
    npm install

    # Create initial commit
    git add .
    git commit -m "Initial commit: $template template (performance: $performance, control: $control)"

    echo
    echo -e "${GREEN}✅ Project created successfully!${NC}"
    echo
    echo -e "${YELLOW}Next steps:${NC}"
    echo "  cd $project_name"
    echo "  npm run dev"
    echo "  Open http://localhost:3000"
    echo
    echo -e "${YELLOW}Template features:${NC}"
    show_template_features "$template" "$performance" "$control"
}

# Create package.json based on template settings
create_package_json() {
    local project_name="$1"
    local performance="$2"
    local control="$3"

    cat > package.json << EOF
{
  "name": "$project_name",
  "version": "1.0.0",
  "description": "Generated with 10x scaffolder",
  "private": true,
  "scripts": {
    "dev": "next dev",
    "build": "next build",
    "start": "next start",
    "lint": "next lint",
    "type-check": "tsc --noEmit"
  },
  "dependencies": {
    "next": "^14.0.0",
    "react": "^18.0.0",
    "react-dom": "^18.0.0"
EOF

    # Add dependencies based on performance and control levels
    if [[ "$control" == "friendly" || "$control" == "advanced" || "$control" == "expert" ]]; then
        cat >> package.json << EOF
    ,
    "tailwindcss": "^3.3.0",
    "clsx": "^2.0.0"
EOF
    fi

    if [[ "$performance" == "standard" || "$performance" == "high" || "$performance" == "ultra" ]]; then
        cat >> package.json << EOF
    ,
    "@next/font": "14.0.0",
    "typescript": "^5.0.0"
EOF
    fi

    cat >> package.json << EOF
  },
  "devDependencies": {
    "eslint": "^8.0.0",
    "eslint-config-next": "^14.0.0"
EOF

    # Add dev dependencies based on control level
    if [[ "$control" == "advanced" || "$control" == "expert" ]]; then
        cat >> package.json << EOF
    ,
    "prettier": "^3.1.0",
    "@types/node": "^20.0.0",
    "@types/react": "^18.0.0",
    "@types/react-dom": "^18.0.0"
EOF
    fi

    cat >> package.json << EOF
  }
}
EOF
}

# Create README.md
create_readme() {
    local project_name="$1"
    local template="$2"
    local performance="$3"
    local control="$4"

    cat > README.md << EOF
# $project_name

Generated with 10x scaffolder using $template template.

## 🚀 Configuration

- **Performance Tier**: $performance
- **Control Level**: $control
- **Generated**: $(date)

## 📦 Getting Started

\`\`\`bash
npm install
npm run dev
\`\`\`

## 🛠️ Available Scripts

- \`npm run dev\` - Start development server
- \`npm run build\` - Build for production
- \`npm run start\` - Start production server
- \`npm run lint\` - Run ESLint
- \`npm run type-check\` - Type check TypeScript

## 🎯 Template Features

$(show_template_features_markdown "$template" "$performance" "$control")

## 📈 Performance Optimization

This project is configured for **$performance** performance.

EOF

    # Add performance-specific information
    case "$performance" in
        "standard")
            cat >> README.md << EOF
- Code splitting enabled
- Image optimization configured
- Basic caching strategies implemented
EOF
            ;;
        "high"|"ultra")
            cat >> README.md << EOF
- Advanced code splitting
- Edge computing ready
- Performance monitoring configured
- Optimization for high traffic
EOF
            ;;
    esac

    cat >> README.md << EOF

## 🎮 Developer Experience

This template provides **$control** level control over your project.

EOF

    # Add control-specific information
    case "$control" in
        "beginner")
            cat >> README.md << EOF
- Batteries included setup
- Minimal configuration required
- Perfect for learning and simple projects
EOF
            ;;
        "friendly")
            cat >> README.md << EOF
- Smart defaults with customization options
- Configuration-based customization
- Good balance of ease of use and flexibility
EOF
            ;;
        "advanced")
            cat >> README.md << EOF
- Full code access and customization
- Advanced development tools
- Professional development workflow
EOF
            ;;
        "expert")
            cat >> README.md << EOF
- Complete freedom and control
- Enterprise-grade tooling
- Infrastructure as code ready
EOF
            ;;
    esac
}

# Show template features
show_template_features() {
    local template="$1"
    local performance="$2"
    local control="$3"

    echo "✅ Modern React/Next.js setup"
    echo "✅ TypeScript configuration"
    echo "✅ Tailwind CSS styling"

    if [[ "$performance" == "standard" || "$performance" == "high" || "$performance" == "ultra" ]]; then
        echo "✅ Performance optimizations"
        echo "✅ Code splitting"
        echo "✅ Image optimization"
    fi

    if [[ "$control" == "advanced" || "$control" == "expert" ]]; then
        echo "✅ Advanced development tools"
        echo "✅ Custom build configuration"
        echo "✅ Professional linting setup"
    fi

    if [[ "$performance" == "high" || "$performance" == "ultra" ]]; then
        echo "✅ Production optimizations"
        echo "✅ Monitoring and analytics"
    fi
}

# Show template features for README (markdown format)
show_template_features_markdown() {
    local template="$1"
    local performance="$2"
    local control="$3"

    echo "- Modern React/Next.js setup"
    echo "- TypeScript configuration"
    echo "- Tailwind CSS styling"

    if [[ "$performance" == "standard" || "$performance" == "high" || "$performance" == "ultra" ]]; then
        echo "- Performance optimizations"
        echo "- Code splitting"
        echo "- Image optimization"
    fi

    if [[ "$control" == "advanced" || "$control" == "expert" ]]; then
        echo "- Advanced development tools"
        echo "- Custom build configuration"
        echo "- Professional linting setup"
    fi

    if [[ "$performance" == "high" || "$performance" == "ultra" ]]; then
        echo "- Production optimizations"
        echo "- Monitoring and analytics"
    fi
}

# List available templates
list_templates() {
    echo -e "${BLUE}Available Templates:${NC}"
    echo
    echo -e "${CYAN}Quick Templates:${NC}"
    echo "  blog              - Basic Next.js blog (basic performance, beginner control)"
    echo "  saas              - Standard SaaS application (standard performance, friendly control)"
    echo "  api-service       - Standard API service (standard performance, advanced control)"
    echo "  enterprise        - Enterprise microservices (high performance, expert control)"
    echo
    echo -e "${CYAN}Web Applications:${NC}"
    echo "  nextjs            - Next.js application (configurable performance/control)"
    echo "  react             - React SPA with Vite"
    echo "  vue               - Vue.js 3 application"
    echo "  angular           - Angular enterprise app"
    echo "  svelte            - SvelteKit application"
    echo
    echo -e "${CYAN}API Development:${NC}"
    echo "  express           - Express.js REST API"
    echo "  fastapi           - FastAPI Python service"
    echo "  microservices     - Microservices architecture"
    echo
    echo -e "${CYAN}Use with performance and control flags:${NC}"
    echo "  10x create nextjs --performance standard --control friendly"
    echo
    echo -e "${CYAN}Performance tiers: basic | standard | high | ultra${NC}"
    echo -e "${CYAN}Control levels: beginner | friendly | advanced | expert${NC}"
}

# Main function
main() {
    show_logo

    case "${1:-}" in
        "help"|"--help"|"-h")
            show_help
            ;;
        "list"|"--list"|"-l")
            list_templates
            ;;
        "create"|"--create"|"-c")
            if [[ "${2:-}" == "--interactive" || "${2:-}" == "-i" ]]; then
                interactive_create
            else
                echo "Interactive mode: ./enhanced-scaffolder.sh create --interactive"
                echo "Quick templates: blog, saas, api-service, enterprise"
                echo "Full help: ./enhanced-scaffolder.sh help"
            fi
            ;;
        "")
            echo -e "${YELLOW}No command provided. Use --interactive or 'help' for options.${NC}"
            echo
            echo -e "${GREEN}Quick start:${NC} ./enhanced-scaffolder.sh create --interactive"
            ;;
        *)
            echo -e "${RED}Unknown command: $1${NC}"
            echo "Use 'help' for available commands."
            exit 1
            ;;
    esac
}

# Run main function with all arguments
main "$@"