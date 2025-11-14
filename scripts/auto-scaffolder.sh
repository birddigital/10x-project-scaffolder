#!/bin/bash

# 🎯 Auto-Scaffolding Hook
# Automatically triggers 10X scaffolder when new directories are created in standalone-projects

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Configuration
STANDALONE_DIR="$HOME/sources/standalone-projects"
AUTO_SCAFFOLD_FILE="$HOME/.claude/.auto-scaffold-enabled"
SCHEDULER_SCRIPT="/Users/bird/.claude/scripts/10x-scaffolder.sh"

show_help() {
    echo -e "${BLUE}🎯 Auto-Scaffolding Hook${NC}"
    echo -e "${CYAN}Automatic project scaffolding for new directories${NC}"
    echo
    echo -e "${YELLOW}Usage:${NC}"
    echo -e "  $0 enable          Enable auto-scaffolding"
    echo -e "  $0 disable         Disable auto-scaffolding"
    echo -e "  $0 status          Check auto-scaffolding status"
    echo -e "  $0 monitor         Start directory monitor"
    echo -e "  $0 <project-name>  Scaffold specific project"
    echo -e "  $0 --help          Show this help"
    echo
    echo -e "${YELLOW}Examples:${NC}"
    echo -e "  $0 enable                  # Enable auto-scaffolding"
    echo -e "  $0 my-new-project          # Scaffold specific project"
    echo -e "  mkdir ~/sources/standalone-projects/cool-app  # Auto-triggers if enabled"
}

enable_auto_scaffold() {
    echo -e "${BLUE}🔧 Enabling auto-scaffolding...${NC}"

    # Create the enabled file
    touch "$AUTO_SCAFFOLD_FILE"

    # Setup shell integration by adding to .zshrc if not already there
    if ! grep -q "auto-scaffolder" ~/.zshrc; then
        echo "" >> ~/.zshrc
        echo "# Auto-scaffolding hook (10X Project Scaffolder)" >> ~/.zshrc
        echo "auto-scaffold() { if [[ -f \"$AUTO_SCAFFOLD_FILE\" ]] && [[ \"\$PWD\" =~ \"standalone-projects\" ]] && [[ -d \"\$1\" ]] && [[ ! -f \"\$1/.scaffolded\" ]]; then echo \"🚀 Auto-scaffolding detected project: \$(basename \"\$1\")\"; /Users/bird/.claude/scripts/10x-scaffolder.sh --auto \"\$(basename \"\$1\")\"; touch \"\$1/.scaffolded\"; fi; }" >> ~/.zshrc
        echo "# Auto-scaffold monitor" >> ~/.zshrc
        echo "alias start-scaffold-monitor='/Users/bird/.claude/scripts/auto-scaffolder.sh monitor'" >> ~/.zshrc
    fi

    echo -e "${GREEN}✅ Auto-scaffolding enabled!${NC}"
    echo -e "${CYAN}📁 Any new directory in $STANDALONE_DIR will trigger scaffolding${NC}"
    echo -e "${CYAN}💡 Restart your shell or run 'source ~/.zshrc' to activate shell integration${NC}"
}

disable_auto_scaffold() {
    echo -e "${YELLOW}🔧 Disabling auto-scaffolding...${NC}"

    # Remove the enabled file
    rm -f "$AUTO_SCAFFOLD_FILE"

    echo -e "${GREEN}✅ Auto-scaffolding disabled${NC}"
}

check_status() {
    if [[ -f "$AUTO_SCAFFOLD_FILE" ]]; then
        echo -e "${GREEN}✅ Auto-scaffolding is ENABLED${NC}"
        echo -e "${CYAN}📁 Monitoring: $STANDALONE_DIR${NC}"
        echo -e "${CYAN}🔧 Scaffolder: $SCHEDULER_SCRIPT${NC}"
    else
        echo -e "${YELLOW}⚠️  Auto-scaffolding is DISABLED${NC}"
        echo -e "${CYAN}💡 Run '$0 enable' to enable auto-scaffolding${NC}"
    fi
}

monitor_directories() {
    echo -e "${BLUE}👁️  Starting directory monitor for $STANDALONE_DIR${NC}"
    echo -e "${YELLOW}💡 Press Ctrl+C to stop monitoring${NC}"
    echo

    # Check if fswatch is available
    if ! command -v fswatch >/dev/null 2>&1; then
        echo -e "${YELLOW}⚠️  fswatch not found. Installing...${NC}"

        # Try to install fswatch
        if command -v brew >/dev/null 2>&1; then
            brew install fswatch
        elif command -v apt-get >/dev/null 2>&1; then
            sudo apt-get update && sudo apt-get install -y fswatch
        else
            echo -e "${RED}❌ Cannot install fswatch. Please install it manually.${NC}"
            echo -e "${CYAN}💡 On macOS: brew install fswatch${NC}"
            echo -e "${CYAN}💡 On Ubuntu: sudo apt-get install fswatch${NC}"
            exit 1
        fi
    fi

    if [[ ! -f "$AUTO_SCAFFOLD_FILE" ]]; then
        echo -e "${YELLOW}⚠️  Auto-scaffolding is not enabled. Enabling now...${NC}"
        enable_auto_scaffold
    fi

    echo -e "${GREEN}👁️  Monitoring for new directories...${NC}"

    # Monitor for directory creation events
    fswatch -o -r --event Created "$STANDALONE_DIR" | while read event; do
        # Give it a moment to settle
        sleep 1

        # Find new directories that don't have .scaffolded file
        find "$STANDALONE_DIR" -maxdepth 1 -type d -mmin -2 -not -name ".*" | while read new_dir; do
            if [[ "$new_dir" != "$STANDALONE_DIR" ]] && [[ ! -f "$new_dir/.scaffolded" ]] && [[ -z "$(ls -A "$new_dir" 2>/dev/null)" ]]; then
                project_name=$(basename "$new_dir")

                echo -e "${GREEN}🚀 Detected new project: $project_name${NC}"
                echo -e "${CYAN}📁 Path: $new_dir${NC}"

                # Trigger auto-scaffolding
                if [[ -x "$SCHEDULER_SCRIPT" ]]; then
                    echo -e "${BLUE}🔧 Triggering auto-scaffolding...${NC}"
                    "$SCHEDULER_SCRIPT" --auto "$project_name" "$new_dir"
                    touch "$new_dir/.scaffolded"
                    echo -e "${GREEN}✅ Auto-scaffolding completed for $project_name${NC}"
                    echo
                else
                    echo -e "${RED}❌ Scaffolder script not found: $SCHEDULER_SCRIPT${NC}"
                fi
            fi
        done
    done
}

scaffold_project() {
    local project_name="$1"
    local custom_path="$2"

    if [[ -z "$project_name" ]]; then
        echo -e "${RED}❌ Project name required${NC}"
        echo -e "${YELLOW}Usage: $0 <project-name> [custom-path]${NC}"
        exit 1
    fi

    echo -e "${BLUE}🏗️  Scaffolding project: $project_name${NC}"

    if [[ -x "$SCHEDULER_SCRIPT" ]]; then
        if [[ -n "$custom_path" ]]; then
            "$SCHEDULER_SCRIPT" --auto "$project_name" "$custom_path"
        else
            "$SCHEDULER_SCRIPT" --auto "$project_name"
        fi
    else
        echo -e "${RED}❌ Scaffolder script not found: $SCHEDULER_SCRIPT${NC}"
        exit 1
    fi
}

# Enhanced mkdir function that triggers scaffolding
smart_mkdir() {
    local dir_path="$1"

    # Create the directory
    mkdir -p "$dir_path"

    # Check if it's in standalone projects and auto-scaffold is enabled
    if [[ -f "$AUTO_SCAFFOLD_FILE" ]] && [[ "$dir_path" =~ "standalone-projects" ]] && [[ -d "$dir_path" ]]; then
        local project_name=$(basename "$dir_path")
        echo -e "${GREEN}🚀 Auto-scaffolding detected project: $project_name${NC}"

        if [[ -x "$SCHEDULER_SCRIPT" ]]; then
            "$SCHEDULER_SCRIPT" --auto "$project_name" "$dir_path"
            touch "$dir_path/.scaffolded"
        fi
    fi
}

# Main execution
case "${1:-}" in
    enable)
        enable_auto_scaffold
        ;;
    disable)
        disable_auto_scaffold
        ;;
    status)
        check_status
        ;;
    monitor)
        monitor_directories
        ;;
    --help|"")
        show_help
        ;;
    *)
        if [[ "$1" == "--auto" ]]; then
            # Called from other scripts
            project_name="$2"
            custom_path="$3"

            if [[ -z "$project_name" ]]; then
                echo -e "${RED}❌ Project name required for auto-scaffolding${NC}"
                exit 1
            fi

            echo -e "${BLUE}🤖 Auto-scaffolding: $project_name${NC}"

            # Run smart detection and creation
            if [[ -x "$SCHEDULER_SCRIPT" ]]; then
                if [[ -n "$custom_path" ]]; then
                    cd "$custom_path"
                else
                    cd "$STANDALONE_DIR"
                    mkdir -p "$project_name"
                    cd "$project_name"
                fi

                # Run smart detection automatically
                smart_detection_result=$(/Users/bird/.claude/scripts/10x-scaffolder.sh --smart-detect "$project_name")

                # Create based on detection
                case "$smart_detection_result" in
                    "nextjs"|"react")
                        echo -e "${CYAN}📦 Detected web project, using Next.js${NC}"
                        # Call the specific scaffolding function
                        ;;
                    "express"|"fastapi")
                        echo -e "${CYAN}📦 Detected API project, using Express${NC}"
                        # Call the specific scaffolding function
                        ;;
                    *)
                        echo -e "${CYAN}📦 Unknown pattern, using generic setup${NC}"
                        # Call generic scaffolding
                        ;;
                esac

            else
                echo -e "${RED}❌ Scaffolder script not available${NC}"
                exit 1
            fi
        else
            scaffold_project "$1" "$2"
        fi
        ;;
esac