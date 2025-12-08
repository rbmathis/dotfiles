#!/usr/bin/env bash
# ==============================================================================
# Dotfiles Installation Script for GitHub Codespaces
# ==============================================================================
# This script automatically installs VS Code extensions and applies custom
# settings when a Codespace is created or rebuilt.
#
# Usage: This script is automatically executed by GitHub Codespaces.
#        You can also run it manually: ./install.sh
# ==============================================================================

set -euo pipefail

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Logging functions
log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

log_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# ==============================================================================
# VS Code Extensions Configuration
# ==============================================================================
# Add or remove extension IDs as needed. Find extension IDs at:
# https://marketplace.visualstudio.com/
extensions=(
  "RobbOwen.synthwave-vscode"        # SynthWave '84 color theme
  "GitHub.copilot"                    # GitHub Copilot AI assistance
  "GitHub.copilot-chat"               # GitHub Copilot chat interface
  "GitHub.copilot-actions"            # GitHub Copilot quick actions
  "GitHub.vscode-github-actions"      # GitHub Actions support
)

# ==============================================================================
# Install VS Code Extensions
# ==============================================================================
log_info "Starting VS Code extension installation..."

if command -v code >/dev/null 2>&1; then
  installed_count=0
  failed_count=0
  
  for ext in "${extensions[@]}"; do
    log_info "Installing extension: $ext"
    if code --install-extension "$ext" >/dev/null 2>&1; then
      log_success "Installed $ext"
      ((installed_count++))
    else
      log_warning "Failed to install $ext (may already be installed or unavailable)"
      ((failed_count++))
    fi
  done
  
  log_success "Extension installation complete: $installed_count succeeded, $failed_count failed/skipped"
else
  log_warning "VS Code CLI not found. Skipping extension installation."
  log_info "Extensions will be installed when VS Code is available."
fi

# ==============================================================================
# Apply VS Code Settings
# ==============================================================================
log_info "Applying VS Code settings..."

# This targets the Codespaces/VS Code Server settings location
settings_file="$HOME/.vscode-remote/data/Machine/settings.json"
SETTINGS_FILE="$settings_file" python - <<'PY'
import json, os, pathlib, sys

try:
    settings_file = pathlib.Path(os.environ["SETTINGS_FILE"])
    settings_file.parent.mkdir(parents=True, exist_ok=True)
    
    # Custom settings to apply
    # Add or modify settings as needed
    settings = {
        "workbench.colorTheme": "SynthWave '84",
        "workbench.sideBar.location": "right"
    }
    
    # Load existing settings
    existing = {}
    if settings_file.exists():
        try:
            existing = json.loads(settings_file.read_text())
        except json.JSONDecodeError:
            print("[WARNING] Existing settings file is malformed. Creating new settings.", file=sys.stderr)
            existing = {}
    
    # Merge settings (new settings override existing ones)
    existing.update(settings)
    
    # Write updated settings
    settings_file.write_text(json.dumps(existing, indent=2) + "\n")
    print("[SUCCESS] VS Code settings applied successfully.")
    
except Exception as e:
    print(f"[ERROR] Failed to apply settings: {e}", file=sys.stderr)
    sys.exit(1)
PY

if [ $? -eq 0 ]; then
  log_success "VS Code settings configured successfully"
else
  log_error "Failed to configure VS Code settings"
  exit 1
fi

# ==============================================================================
# Optional: Additional Customizations
# ==============================================================================
# Uncomment and customize the sections below as needed

# Git Configuration
# log_info "Configuring git..."
# git config --global user.name "Your Name"
# git config --global user.email "your.email@example.com"
# git config --global core.editor "code --wait"
# log_success "Git configured"

# Shell Aliases
# log_info "Setting up shell aliases..."
# cat >> ~/.bashrc <<'EOF'
# # Custom aliases
# alias gs='git status'
# alias gp='git pull'
# alias gc='git commit'
# alias gd='git diff'
# alias ll='ls -alh'
# EOF
# log_success "Shell aliases configured"

# Python/Node/Tool installations
# log_info "Installing additional tools..."
# pip install --user some-package
# npm install -g some-package
# log_success "Additional tools installed"

# ==============================================================================
# Installation Complete
# ==============================================================================
log_success "Dotfiles installation completed successfully!"
log_info "Restart VS Code or reload the window to see all changes."

