#!/bin/bash

# 🚀 10X Project Scaffolding System
# Interactive menu-driven project creation with centralized boilerplate database

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
BOLD='\033[1m'
NC='\033[0m' # No Color

# Configuration
STANDALONE_DIR="$HOME/sources/standalone-projects"
BOILERPLATE_DB="/Users/bird/.claude/boilerplates/database.json"
USERNAME="birddigital"

# UI Components
draw_header() {
    clear
    echo -e "${BLUE}${BOLD}╔══════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${BLUE}${BOLD}║                    🚀 10X PROJECT SCAFFOLDER                    ║${NC}"
    echo -e "${BLUE}${BOLD}║              Intelligent Project Creation System               ║${NC}"
    echo -e "${BLUE}${BOLD}╚══════════════════════════════════════════════════════════════╝${NC}"
    echo
}

draw_box() {
    local text="$1"
    local color="${2:-$CYAN}"
    local width=50
    local padding=$((($width - ${#text}) / 2))

    echo -e "${color}┌──────────────────────────────────────────────────┐${NC}"
    printf "${color}│${NC} %*s%s%*s ${color}│${NC}\n" $padding "" "$text" $((width - $padding - ${#text})) ""
    echo -e "${color}└──────────────────────────────────────────────────┘${NC}"
}

show_menu() {
    draw_header
    echo -e "${MAGENTA}${BOLD}📋 Select Project Type:${NC}"
    echo
    echo -e "${CYAN}  1) 🌐 Web Applications${NC}"
    echo -e "${CYAN}  2) 🔌 API Services${NC}"
    echo -e "${CYAN}  3) 📱 Mobile Apps${NC}"
    echo -e "${CYAN}  4) 🤖 Machine Learning${NC}"
    echo -e "${CYAN}  5) ⛓️  Blockchain${NC}"
    echo -e "${CYAN}  6) 💻 CLI Tools${NC}"
    echo -e "${CYAN}  7) 🖥️  Desktop Apps${NC}"
    echo -e "${CYAN}  8) 🎯 Smart Detection (Auto-detect from name)${NC}"
    echo
    echo -e "${YELLOW}  q) Quit${NC}"
    echo
    echo -ne "${GREEN}Choose an option: ${NC}"
}

show_web_menu() {
    draw_header
    draw_box "🌐 Web Application Frameworks" "${BLUE}"
    echo
    echo -e "${CYAN}  1) ⚛️  Next.js Full-Stack${NC}"
    echo -e "     ${YELLOW}Production-ready with TypeScript, Tailwind, Auth${NC}"
    echo
    echo -e "${CYAN}  2) ⚛️  React SPA (Vite)${NC}"
    echo -e "     ${YELLOW}Modern React with TypeScript and Tailwind${NC}"
    echo
    echo -e "${CYAN}  b) 🔙 Back to Main Menu${NC}"
    echo -e "${YELLOW}  q) Quit${NC}"
    echo
    echo -ne "${GREEN}Choose a framework: ${NC}"
}

show_api_menu() {
    draw_header
    draw_box "🔌 API Service Frameworks" "${BLUE}"
    echo
    echo -e "${CYAN}  1) 🚀 Express.js (Node.js)${NC}"
    echo -e "     ${YELLOW}REST API with TypeScript, auth, and testing${NC}"
    echo
    echo -e "${CYAN}  2) ⚡ FastAPI (Python)${NC}"
    echo -e "     ${YELLOW}High-performance async API with SQLAlchemy${NC}"
    echo
    echo -e "${CYAN}  b) 🔙 Back to Main Menu${NC}"
    echo -e "${YELLOW}  q) Quit${NC}"
    echo
    echo -ne "${GREEN}Choose a framework: ${NC}"
}

get_project_info() {
    echo
    echo -e "${MAGENTA}${BOLD}📝 Project Information${NC}"
    echo

    # Get project name with smart detection
    while true; do
        echo -ne "${CYAN}Project name (kebab-case): ${NC}"
        read -r PROJECT_NAME

        if [[ -z "$PROJECT_NAME" ]]; then
            echo -e "${RED}❌ Project name cannot be empty${NC}"
            continue
        fi

        # Validate project name format
        if [[ ! "$PROJECT_NAME" =~ ^[a-z][a-z0-9-]*$ ]]; then
            echo -e "${RED}❌ Use kebab-case (lowercase, numbers, hyphens only)${NC}"
            continue
        fi

        # Check if project already exists
        if [[ -d "$STANDALONE_DIR/$PROJECT_NAME" ]]; then
            echo -e "${RED}❌ Project '$PROJECT_NAME' already exists${NC}"
            continue
        fi

        break
    done

    echo -ne "${CYAN}Project description: ${NC}"
    read -r DESCRIPTION

    if [[ -z "$DESCRIPTION" ]]; then
        DESCRIPTION="$PROJECT_NAME - standalone project"
    fi

    echo
    echo -e "${GREEN}✅ Project configured: $PROJECT_NAME${NC}"
    echo -e "${GREEN}📝 Description: $DESCRIPTION${NC}"
    echo
}

smart_detection() {
    local name="$1"

    # Convert to lowercase for detection
    local lower_name=$(echo "$name" | tr '[:upper:]' '[:lower:]')

    echo -e "${MAGENTA}${BOLD}🧠 Smart Detection Analysis${NC}"
    echo
    echo -e "${CYAN}Analyzing project name: ${BOLD}$name${NC}"
    echo

    # Web detection patterns
    if [[ "$lower_name" =~ (app|web|frontend|ui|dashboard|portal) ]]; then
        if [[ "$lower_name" =~ (next|nuxt) ]]; then
            echo -e "${GREEN}🔍 Detected: Next.js Application${NC}"
            return 101
        elif [[ "$lower_name" =~ (react|spa) ]]; then
            echo -e "${GREEN}🔍 Detected: React SPA${NC}"
            return 102
        else
            echo -e "${GREEN}🔍 Detected: Web Application (Next.js recommended)${NC}"
            return 101
        fi
    fi

    # API detection patterns
    if [[ "$lower_name" =~ (api|backend|server|service|rest|graphql) ]]; then
        if [[ "$lower_name" =~ (express|node) ]]; then
            echo -e "${GREEN}🔍 Detected: Express.js API${NC}"
            return 201
        elif [[ "$lower_name" =~ (fast|python) ]]; then
            echo -e "${GREEN}🔍 Detected: FastAPI Service${NC}"
            return 202
        else
            echo -e "${GREEN}🔍 Detected: API Service${NC}"
            return 201
        fi
    fi

    # Mobile detection patterns
    if [[ "$lower_name" =~ (mobile|app|ios|android|react-native|flutter) ]]; then
        if [[ "$lower_name" =~ (react-native|rn) ]]; then
            echo -e "${GREEN}🔍 Detected: React Native App${NC}"
            return 301
        else
            echo -e "${GREEN}🔍 Detected: Mobile Application${NC}"
            return 301
        fi
    fi

    # ML detection patterns
    if [[ "$lower_name" =~ (ml|ai|model|training|prediction|mlflow|dataset) ]]; then
        echo -e "${GREEN}🔍 Detected: Machine Learning Project${NC}"
        return 401
    fi

    # Blockchain detection patterns
    if [[ "$lower_name" =~ (blockchain|crypto|defi|nft|web3|solidity|contract) ]]; then
        echo -e "${GREEN}🔍 Detected: Blockchain Project${NC}"
        return 501
    fi

    # CLI detection patterns
    if [[ "$lower_name" =~ (cli|tool|utility|cmd|shell) ]]; then
        if [[ "$lower_name" =~ (rust) ]]; then
            echo -e "${GREEN}🔍 Detected: Rust CLI Tool${NC}"
            return 601
        else
            echo -e "${GREEN}🔍 Detected: CLI Application${NC}"
            return 601
        fi
    fi

    # Desktop detection patterns
    if [[ "$lower_name" =~ (desktop|app|gui|tauri|electron) ]]; then
        if [[ "$lower_name" =~ (tauri) ]]; then
            echo -e "${GREEN}🔍 Detected: Tauri Desktop App${NC}"
            return 701
        else
            echo -e "${GREEN}🔍 Detected: Desktop Application${NC}"
            return 701
        fi
    fi

    # Default to Next.js if no pattern matches
    echo -e "${YELLOW}🔍 No specific pattern detected. Defaulting to Next.js${NC}"
    echo -e "${YELLOW}💡 Use manual selection for more options${NC}"
    return 101
}

get_boilerplate() {
    local category="$1"
    local type="$2"

    if [[ ! -f "$BOILERPLATE_DB" ]]; then
        echo -e "${RED}❌ Boilerplate database not found: $BOILERPLATE_DB${NC}"
        exit 1
    fi

    # Parse JSON and extract boilerplate (simplified - in real implementation, use jq)
    local boilerplate_path=".$category.$type"

    echo -e "${BLUE}📚 Loading boilerplate: $category > $type${NC}"

    # For now, return a simplified structure
    # In a real implementation, you'd use jq to parse the JSON properly
    echo "category:$category,type:$type"
}

create_project() {
    local boilerplate="$1"
    local project_name="$2"
    local description="$3"

    echo
    draw_box "🏗️  Creating Project..." "${GREEN}"
    echo

    # Parse boilerplate info
    IFS=',' read -r category_info type_info <<< "$boilerplate"
    local category="${category_info#category:}"
    local type="${type_info#type:}"

    echo -e "${CYAN}Creating: $category > $type${NC}"
    echo -e "${CYAN}Project: $project_name${NC}"
    echo -e "${CYAN}Description: $description${NC}"
    echo

    # Create project directory
    local project_dir="$STANDALONE_DIR/$project_name"
    mkdir -p "$project_dir"

    # Initialize git
    cd "$project_dir"
    git init >/dev/null 2>&1

    # Create basic structure based on category
    case "$category" in
        "web")
            create_web_project "$type" "$project_name" "$description"
            ;;
        "api")
            create_api_project "$type" "$project_name" "$description"
            ;;
        *)
            echo -e "${YELLOW}⚠️  Using generic project structure${NC}"
            create_generic_project "$project_name" "$description"
            ;;
    esac

    echo
    echo -e "${GREEN}✅ Project created successfully!${NC}"
    echo
    echo -e "${CYAN}📍 Location: $project_dir${NC}"
    echo -e "${CYAN}🔧 Next steps:${NC}"
    echo -e "${YELLOW}   cd $project_name${NC}"
    echo -e "${YELLOW}   # Follow the README instructions${NC}"

    # Ask for GitHub setup
    echo
    echo -ne "${CYAN}Create GitHub repository? (y/n): ${NC}"
    read -r create_github

    if [[ "$create_github" =~ ^[Yy]$ ]]; then
        if [[ -x "/Users/bird/.claude/scripts/github-auth-fix.sh" ]]; then
            echo -e "${BLUE}🔗 Setting up GitHub repository...${NC}"
            /Users/bird/.claude/scripts/github-auth-fix.sh "$project_name" "$description" "$USERNAME"
        else
            echo -e "${RED}❌ GitHub auth script not found${NC}"
        fi
    fi

    # Ask to open in editor
    echo
    echo -ne "${CYAN}Open project in VS Code? (y/n): ${NC}"
    read -r open_editor

    if [[ "$open_editor" =~ ^[Yy]$ ]]; then
        if command -v code >/dev/null 2>&1; then
            code "$project_dir"
            echo -e "${GREEN}✅ Opened in VS Code${NC}"
        else
            echo -e "${YELLOW}⚠️  VS Code not found${NC}"
        fi
    fi
}

create_web_project() {
    local type="$1"
    local project_name="$2"
    local description="$3"

    case "$type" in
        "nextjs")
            echo -e "${CYAN}📦 Setting up Next.js project...${NC}"
            npm create next-app@latest . --typescript --tailwind --eslint --app --src-dir --import-alias "@/*" >/dev/null 2>&1
            npm install >/dev/null 2>&1
            ;;
        "react")
            echo -e "${CYAN}📦 Setting up React Vite project...${NC}"
            npm create vite@latest . -- --template react-ts >/dev/null 2>&1
            npm install >/dev/null 2>&1
            ;;
    esac

    # Create enhanced README
    cat > README.md << EOF
# $project_name

$description

## 🚀 Getting Started

### Prerequisites
- Node.js 18+
- npm or yarn

### Installation
\`\`\`bash
npm install
\`\`\`

### Development
\`\`\`bash
npm run dev
\`\`\`

### Build
\`\`\`bash
npm run build
\`\`\`

## 📝 Development Notes

This project was created using the 10X Project Scaffolder.

### Redis Task Management
Use the following format for development tasks:
\`\`\`bash
redis-cli HSET $project_name:feature:task:1.0.0:pending title "Task title" status "pending" description "Task details"
\`\`\`

---

Created on $(date +%Y-%m-%d) with ❤️ using 10X Scaffolder
EOF

    # Create CLAUDE.md
    cat > CLAUDE.md << EOF
# $project_name - Claude Instructions

## Project Overview
$description

## Development Standards
- Follow the global CLAUDE.md instructions
- All development tasks must be documented in Redis before starting
- Use the Redis task format: \`$project_name:feature:task:1.0.0:pending\`

## Project-Specific Configuration
- Framework: $(echo "$type" | sed 's/\b\w/\u&/g')
- Language: TypeScript
- Styling: Tailwind CSS

## Redis Task Examples
\`\`\`bash
# Create main task
redis-cli HSET $project_name:auth:task:1.0.0:pending title "Implement authentication" status "pending" description "Add user authentication system"

# Create subtasks
redis-cli HSET $project_name:auth:task:1.1:pending title "Setup auth context" status "pending"
redis-cli HSET $project_name:auth:task:1.2:pending title "Create login form" status "pending"
\`\`\`

## Development Workflow
1. Create Redis task before starting work
2. Follow branch naming convention: \`feature/task-description\`
3. Commit with Redis task reference: \`feat: implement auth (task:1.0.0)\`
4. Update task status as work progresses
5. Mark task complete when finished
EOF

    git add . >/dev/null 2>&1
    git commit -m "Initial commit with $type scaffold" >/dev/null 2>&1
}

create_api_project() {
    local type="$1"
    local project_name="$2"
    local description="$3"

    case "$type" in
        "express")
            echo -e "${CYAN}📦 Setting up Express.js API...${NC}"
            npm init -y >/dev/null 2>&1
            npm install express cors helmet dotenv bcryptjs jsonwebtoken >/dev/null 2>&1
            npm install -D @types/express @types/cors @types/bcryptjs @types/jsonwebtoken @types/node typescript nodemon ts-node jest @types/jest >/dev/null 2>&1

            # Create basic server structure
            mkdir -p src/routes src/middleware src/controllers src/models src/utils tests

            cat > src/server.ts << 'EOF'
import express from 'express';
import cors from 'cors';
import helmet from 'helmet';
import dotenv from 'dotenv';

dotenv.config();

const app = express();
const PORT = process.env.PORT || 3000;

app.use(helmet());
app.use(cors());
app.use(express.json());

app.get('/api/health', (req, res) => {
  res.json({
    status: 'OK',
    timestamp: new Date().toISOString(),
    service: '{{projectName}}'
  });
});

app.listen(PORT, () => {
  console.log(`🚀 Server running on port ${PORT}`);
});
EOF

            # Update package.json scripts
            npm pkg set scripts.dev="nodemon src/server.ts" >/dev/null 2>&1
            npm pkg set scripts.build="tsc" >/dev/null 2>&1
            npm pkg set scripts.start="node dist/server.js" >/dev/null 2>&1
            npm pkg set scripts.test="jest" >/dev/null 2>&1
            ;;
    esac

    # Create README and CLAUDE.md similar to web projects
    cat > README.md << EOF
# $project_name

$description

## 🚀 API Documentation

### Base URL
\`http://localhost:3000/api\`

### Endpoints
- \`GET /health\` - Health check endpoint

### Development
\`\`\`bash
npm run dev
\`\`\`

### Testing
\`\`\`bash
npm test
\`\`\`

---

Created on $(date +%Y-%m-%d) with ❤️ using 10X Scaffolder
EOF

    git add . >/dev/null 2>&1
    git commit -m "Initial commit with $type API scaffold" >/dev/null 2>&1
}

create_generic_project() {
    local project_name="$1"
    local description="$2"

    echo -e "${CYAN}📦 Setting up generic project...${NC}"

    # Create basic structure
    mkdir -p src docs tests config

    cat > README.md << EOF
# $project_name

$description

## 🚀 Getting Started

### Development
\`\`\`bash
# Add your development commands here
\`\`\`

## 📝 Project Structure
- \`src/\` - Source code
- \`docs/\` - Documentation
- \`tests/\` - Test files
- \`config/\` - Configuration files

---

Created on $(date +%Y-%m-%d) with ❤️ using 10X Scaffolder
EOF

    git add . >/dev/null 2>&1
    git commit -m "Initial commit" >/dev/null 2>&1
}

# Main menu loop
main() {
    while true; do
        show_menu
        read -r choice
        echo

        case $choice in
            1)
                while true; do
                    show_web_menu
                    read -r web_choice
                    echo

                    case $web_choice in
                        1)
                            get_project_info
                            create_project "web:nextjs" "$PROJECT_NAME" "$DESCRIPTION"
                            break 2
                            ;;
                        2)
                            get_project_info
                            create_project "web:react" "$PROJECT_NAME" "$DESCRIPTION"
                            break 2
                            ;;
                        b)
                            break
                            ;;
                        q)
                            echo -e "${GREEN}👋 Goodbye!${NC}"
                            exit 0
                            ;;
                        *)
                            echo -e "${RED}❌ Invalid option. Please try again.${NC}"
                            ;;
                    esac
                done
                ;;
            2)
                while true; do
                    show_api_menu
                    read -r api_choice
                    echo

                    case $api_choice in
                        1)
                            get_project_info
                            create_project "api:express" "$PROJECT_NAME" "$DESCRIPTION"
                            break 2
                            ;;
                        2)
                            get_project_info
                            create_project "api:fastapi" "$PROJECT_NAME" "$DESCRIPTION"
                            break 2
                            ;;
                        b)
                            break
                            ;;
                        q)
                            echo -e "${GREEN}👋 Goodbye!${NC}"
                            exit 0
                            ;;
                        *)
                            echo -e "${RED}❌ Invalid option. Please try again.${NC}"
                            ;;
                    esac
                done
                ;;
            8)
                echo -e "${MAGENTA}${BOLD}🎯 Smart Detection Mode${NC}"
                echo
                echo -ne "${CYAN}Enter project name for smart detection: ${NC}"
                read -r smart_name

                if [[ -n "$smart_name" ]]; then
                    smart_detection "$smart_name"
                    echo

                    echo -ne "${CYAN}Use detected configuration? (y/n): ${NC}"
                    read -r use_detected

                    if [[ "$use_detected" =~ ^[Yy]$ ]]; then
                        # Get the detected result (simplified)
                        PROJECT_NAME="$smart_name"
                        DESCRIPTION=""
                        get_project_info

                        # Use detected boilerplate (simplified mapping)
                        case "$?" in
                            101|102)
                                create_project "web:nextjs" "$PROJECT_NAME" "$DESCRIPTION"
                                ;;
                            201|202)
                                create_project "api:express" "$PROJECT_NAME" "$DESCRIPTION"
                                ;;
                            *)
                                create_project "web:nextjs" "$PROJECT_NAME" "$DESCRIPTION"
                                ;;
                        esac
                    else
                        continue
                    fi
                fi
                ;;
            q)
                echo -e "${GREEN}👋 Goodbye!${NC}"
                exit 0
                ;;
            *)
                echo -e "${RED}❌ Invalid option. Please try again.${NC}"
                ;;
        esac

        echo
        echo -ne "${CYAN}Press Enter to continue...${NC}"
        read -r
    done
}

# Check if standalone directory exists
if [[ ! -d "$STANDALONE_DIR" ]]; then
    echo -e "${RED}❌ Standalone projects directory not found: $STANDALONE_DIR${NC}"
    exit 1
fi

# Start the application
main