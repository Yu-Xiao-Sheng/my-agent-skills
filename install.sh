#!/bin/bash

# Agent Skills Universal Installer
# Compatible with: Claude Code, OpenClaw, Cursor, Windsurf, Codex CLI, and more
#
# Usage:
#   ./install.sh                  # Install all skills (auto-detect tool)
#   ./install.sh skill-name       # Install specific skill
#   ./install.sh --list           # List available skills
#   ./install.sh --tool claude    # Specify target tool
#   ./install.sh --help           # Show help

set -e

REPO_URL="https://github.com/YOUR_USERNAME/my-claude-skills"
TEMP_DIR=$(mktemp -d)

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Default skills directories for each tool
declare -A SKILLS_DIRS=(
    ["claude"]="$HOME/.claude/skills"
    ["openclaw"]="$HOME/.openclaw/skills"
    ["codex"]="$HOME/.codex/skills"
    ["cursor"]=".cursor/skills"
    ["windsurf"]=".windsurf/skills"
)

# Tool display names
declare -A TOOL_NAMES=(
    ["claude"]="Claude Code"
    ["openclaw"]="OpenClaw"
    ["codex"]="Codex CLI"
    ["cursor"]="Cursor"
    ["windsurf"]="Windsurf"
)

print_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[✓]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[!]${NC} $1"
}

print_error() {
    echo -e "${RED}[✗]${NC} $1"
}

print_header() {
    echo -e "${CYAN}$1${NC}"
}

# Cleanup on exit
cleanup() {
    rm -rf "$TEMP_DIR"
}
trap cleanup EXIT

# Show help
show_help() {
    echo ""
    print_header "Agent Skills Universal Installer"
    echo ""
    echo "Usage:"
    echo "  $0                    Install all skills (auto-detect tool)"
    echo "  $0 <skill-name>       Install specific skill"
    echo "  $0 --list             List available skills"
    echo "  $0 --tool <tool>      Specify target tool"
    echo "  $0 --help             Show this help"
    echo ""
    echo "Supported tools:"
    for tool in "${!TOOL_NAMES[@]}"; do
        echo "  $tool    ${TOOL_NAMES[$tool]}"
    done
    echo ""
    echo "Examples:"
    echo "  $0 skill-finder              # Install skill-finder"
    echo "  $0 --tool openclaw           # Install all to OpenClaw"
    echo "  $0 skill-finder --tool cursor  # Install to Cursor project"
    echo ""
    exit 0
}

# Detect which tool is being used
detect_tool() {
    # Check for Claude Code
    if [ -d "$HOME/.claude/skills" ] || command -v claude &> /dev/null; then
        echo "claude"
        return
    fi

    # Check for OpenClaw
    if [ -d "$HOME/.openclaw/skills" ] || command -v openclaw &> /dev/null; then
        echo "openclaw"
        return
    fi

    # Check for project-level tools (Cursor, Windsurf)
    if [ -d ".cursor/skills" ]; then
        echo "cursor"
        return
    fi

    if [ -d ".windsurf/skills" ]; then
        echo "windsurf"
        return
    fi

    # Check for Codex
    if [ -d "$HOME/.codex/skills" ] || command -v codex &> /dev/null; then
        echo "codex"
        return
    fi

    # Default to Claude Code
    echo "claude"
}

# Get skills directory for tool
get_skills_dir() {
    local tool="$1"
    echo "${SKILLS_DIRS[$tool]}"
}

# Ensure skills directory exists
ensure_skills_dir() {
    local skills_dir="$1"
    local tool="$2"

    if [ ! -d "$skills_dir" ]; then
        print_info "Creating skills directory: $skills_dir"
        mkdir -p "$skills_dir"
    fi
}

# Download repository
download_repo() {
    print_info "Downloading skills repository..."

    if command -v git &> /dev/null; then
        git clone --depth 1 "$REPO_URL" "$TEMP_DIR/repo" 2>/dev/null || {
            print_error "Failed to clone repository"
            exit 1
        }
    else
        print_error "Git is required but not installed."
        print_info "Install git: https://git-scm.com/downloads"
        exit 1
    fi
}

# Install a single skill
install_skill() {
    local skill_name="$1"
    local skills_dir="$2"
    local skill_source="$TEMP_DIR/repo/$skill_name"

    if [ ! -d "$skill_source" ]; then
        print_error "Skill not found: $skill_name"
        echo ""
        echo "Available skills:"
        ls -d "$TEMP_DIR/repo"/*/ 2>/dev/null | xargs -n1 basename 2>/dev/null || echo "  (none found)"
        exit 1
    fi

    if [ ! -f "$skill_source/SKILL.md" ]; then
        print_error "Invalid skill: SKILL.md not found in $skill_name"
        exit 1
    fi

    print_info "Installing: $skill_name"

    # Remove existing installation if present
    if [ -d "$skills_dir/$skill_name" ]; then
        print_warning "Replacing existing: $skill_name"
        rm -rf "$skills_dir/$skill_name"
    fi

    # Copy skill to skills directory
    cp -r "$skill_source" "$skills_dir/"

    # Verify installation
    if [ -f "$skills_dir/$skill_name/SKILL.md" ]; then
        print_success "Installed: $skill_name"
    else
        print_error "Installation failed for: $skill_name"
        exit 1
    fi
}

# Install all skills
install_all_skills() {
    local skills_dir="$1"

    print_info "Installing all skills..."

    local count=0
    for skill_dir in "$TEMP_DIR/repo"/*/; do
        if [ -f "$skill_dir/SKILL.md" ]; then
            local skill_name=$(basename "$skill_dir")
            install_skill "$skill_name" "$skills_dir"
            ((count++))
        fi
    done

    if [ $count -eq 0 ]; then
        print_warning "No skills found to install"
    else
        print_success "Installed $count skill(s)"
    fi
}

# List available skills
list_skills() {
    print_header "Available Skills"
    echo ""

    local count=0
    for skill_dir in "$TEMP_DIR/repo"/*/; do
        if [ -f "$skill_dir/SKILL.md" ]; then
            local skill_name=$(basename "$skill_dir")
            local description=$(grep -E "^description:" "$skill_dir/SKILL.md" 2>/dev/null | head -1 | sed 's/description: *//' | cut -c1-60)
            [ -z "$description" ] && description="No description"

            echo -e "  ${GREEN}$skill_name${NC}"
            echo "    $description"
            echo ""
            ((count++))
        fi
    done

    if [ $count -eq 0 ]; then
        print_warning "No skills found in repository"
    fi
}

# Main
main() {
    local target_tool=""
    local skill_to_install=""
    local show_list=false

    # Parse arguments
    while [[ $# -gt 0 ]]; do
        case $1 in
            --help|-h)
                show_help
                ;;
            --list|-l)
                show_list=true
                ;;
            --tool|-t)
                target_tool="$2"
                shift
                ;;
            *)
                if [[ -z "$skill_to_install" ]]; then
                    skill_to_install="$1"
                fi
                ;;
        esac
        shift
    done

    # Banner
    echo ""
    echo "╔════════════════════════════════════════════╗"
    echo "║      Agent Skills Universal Installer      ║"
    echo "║     Compatible with all Agent Skills       ║"
    echo "╚════════════════════════════════════════════╝"
    echo ""

    # Download repository first
    download_repo

    # Handle --list
    if [ "$show_list" = true ]; then
        list_skills
        exit 0
    fi

    # Detect or use specified tool
    if [ -z "$target_tool" ]; then
        target_tool=$(detect_tool)
        print_info "Auto-detected tool: ${TOOL_NAMES[$target_tool]}"
    else
        if [ -z "${TOOL_NAMES[$target_tool]}" ]; then
            print_error "Unknown tool: $target_tool"
            echo "Supported tools: ${!TOOL_NAMES[*]}"
            exit 1
        fi
        print_info "Target tool: ${TOOL_NAMES[$target_tool]}"
    fi

    # Get skills directory
    local skills_dir=$(get_skills_dir "$target_tool")
    ensure_skills_dir "$skills_dir" "$target_tool"

    echo ""

    # Install skills
    if [ -n "$skill_to_install" ]; then
        install_skill "$skill_to_install" "$skills_dir"
    else
        install_all_skills "$skills_dir"
    fi

    # Summary
    echo ""
    print_success "Installation complete!"
    echo ""
    echo "Skills directory: $skills_dir"
    echo "Target tool: ${TOOL_NAMES[$target_tool]}"
    echo ""
    echo "Next steps:"
    echo "  1. Restart your AI tool if it's running"
    echo "  2. The skills will be automatically loaded"
    echo "  3. Trigger skills by describing tasks that match their descriptions"
    echo ""
}

main "$@"
