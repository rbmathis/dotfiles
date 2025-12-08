# Dotfiles Template for GitHub Codespaces

Use this template to create your own dotfiles repository so every Codespace you open automatically installs your preferred VS Code extensions, applies custom settings, and configures your development environment.

## 🚀 Quick Start

### Setup Your Dotfiles Repository

1. **Create a new repository** (public or private), e.g., `github.com/<you>/dotfiles`
2. **Copy the contents** of this `dotfiles-template` folder into your repo root
3. **Make the script executable**: 
   ```bash
   chmod +x install.sh
   ```
4. **Push to GitHub**:
   ```bash
   git add .
   git commit -m "Add Codespaces dotfiles"
   git push -u origin main
   ```
5. **Configure GitHub Codespaces**:
   - Go to [GitHub Settings → Codespaces → Dotfiles](https://github.com/settings/codespaces)
   - Set your dotfiles repository to `github.com/<you>/dotfiles`
   - Set the install script path: `install.sh`
6. **Create or rebuild a Codespace** - your dotfiles will be automatically applied!

## 📦 What install.sh Does

The installation script performs the following actions:

### 1. Installs VS Code Extensions
- **SynthWave '84** (`RobbOwen.synthwave-vscode`) - Retro-wave color theme
- **GitHub Copilot** (`GitHub.copilot`) - AI-powered code completion
- **Copilot Chat** (`GitHub.copilot-chat`) - Conversational AI assistant
- **Copilot Actions** (`GitHub.copilot-actions`) - Quick AI-powered actions
- **GitHub Actions** (`GitHub.vscode-github-actions`) - Workflow management

### 2. Applies VS Code Settings
- Sets color theme to SynthWave '84
- Positions Side Bar on the right
- Merges settings (doesn't overwrite existing configuration)

### 3. Logging and Error Handling
- Provides colored output for easy debugging
- Reports success/failure for each extension
- Handles missing dependencies gracefully

## ✨ Customization Examples

### Adding More Extensions

Edit the `extensions` array in `install.sh`:

```bash
extensions=(
  "RobbOwen.synthwave-vscode"
  "GitHub.copilot"
  "GitHub.copilot-chat"
  "GitHub.copilot-actions"
  "GitHub.vscode-github-actions"
  
  # Popular additions:
  "eamodio.gitlens"                    # Enhanced Git features
  "ms-python.python"                   # Python support
  "dbaeumer.vscode-eslint"             # JavaScript linting
  "esbenp.prettier-vscode"             # Code formatter
  "ms-azuretools.vscode-docker"        # Docker support
  "redhat.vscode-yaml"                 # YAML language support
)
```

**Find extension IDs**: Right-click any extension in VS Code → "Copy Extension ID"

### Customizing VS Code Settings

Modify the `settings` dictionary in `install.sh`:

```python
settings = {
    "workbench.colorTheme": "SynthWave '84",
    "workbench.sideBar.location": "right",
    
    # Editor settings
    "editor.fontSize": 14,
    "editor.fontFamily": "'Fira Code', Consolas, monospace",
    "editor.fontLigatures": True,
    "editor.minimap.enabled": False,
    "editor.tabSize": 2,
    "editor.wordWrap": "on",
    
    # File settings
    "files.autoSave": "afterDelay",
    "files.autoSaveDelay": 1000,
    
    # Terminal settings
    "terminal.integrated.fontSize": 13,
    "terminal.integrated.cursorBlinking": True,
}
```

### Adding Git Configuration

Uncomment and customize the Git section in `install.sh`:

```bash
# Git Configuration
log_info "Configuring git..."
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
git config --global core.editor "code --wait"
git config --global init.defaultBranch "main"
git config --global pull.rebase false
log_success "Git configured"
```

### Adding Shell Aliases

Uncomment and customize the shell aliases section:

```bash
# Shell Aliases
log_info "Setting up shell aliases..."
cat >> ~/.bashrc <<'EOF'
# Git shortcuts
alias gs='git status'
alias gp='git pull'
alias gps='git push'
alias gc='git commit'
alias gco='git checkout'
alias gb='git branch'
alias gd='git diff'
alias gl='git log --oneline --graph --decorate --all'

# Directory navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ll='ls -alh'
alias la='ls -A'

# Docker shortcuts
alias dps='docker ps'
alias dimg='docker images'
alias dstop='docker stop $(docker ps -q)'

# Development
alias python='python3'
alias pip='pip3'
EOF
log_success "Shell aliases configured"
```

### Installing Additional Tools

Add tool installations at the end of `install.sh`:

```bash
# Python/Node/Tool installations
log_info "Installing additional tools..."

# Python packages
pip install --user black flake8 pytest requests

# Node.js packages
npm install -g typescript ts-node nodemon

# Other CLI tools
# curl -fsSL https://get.docker.com | sh

log_success "Additional tools installed"
```

## 🧪 Testing Your Dotfiles

### Test Locally

```bash
cd /path/to/your/dotfiles
chmod +x install.sh
./install.sh
```

### Test in a Codespace

1. Create a new Codespace from any repository
2. Check the creation logs for your install script output
3. Verify extensions are installed
4. Check that settings are applied
5. Test any custom aliases or configurations

### Debugging

If something doesn't work:

1. **Check the logs**: Codespaces shows installation logs during startup
2. **Run manually**: Open a terminal in the Codespace and run `~/.dotfiles/install.sh`
3. **Verify paths**: Ensure script paths in GitHub settings match your repo structure
4. **Check permissions**: Ensure `install.sh` is executable (`chmod +x install.sh`)

## 📚 Advanced Examples

### Multi-Language Development Setup

```bash
# Language-specific extensions
extensions=(
  # Base extensions
  "RobbOwen.synthwave-vscode"
  "GitHub.copilot"
  
  # Python
  "ms-python.python"
  "ms-python.vscode-pylance"
  
  # JavaScript/TypeScript
  "dbaeumer.vscode-eslint"
  "esbenp.prettier-vscode"
  
  # Go
  "golang.go"
  
  # Rust
  "rust-lang.rust-analyzer"
  
  # Docker & Kubernetes
  "ms-azuretools.vscode-docker"
  "ms-kubernetes-tools.vscode-kubernetes-tools"
)
```

### Custom Prompt with Oh My Posh

```bash
# Install Oh My Posh
log_info "Installing Oh My Posh..."
curl -s https://ohmyposh.dev/install.sh | bash -s
echo 'eval "$(oh-my-posh init bash --config ~/.poshthemes/paradox.omp.json)"' >> ~/.bashrc
log_success "Oh My Posh installed"
```

### Node Version Manager (NVM)

```bash
# Install NVM
log_info "Installing NVM..."
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
nvm install --lts
log_success "NVM installed"
```

## 📖 How It Works

When you create or rebuild a Codespace with dotfiles configured:

1. **Clone**: GitHub automatically clones your dotfiles repository to `~/.dotfiles`
2. **Execute**: GitHub runs the installation script you specified
3. **Install**: Extensions are installed via the VS Code CLI
4. **Configure**: Settings are merged into VS Code configuration
5. **Ready**: Your personalized Codespace is ready to use!

## 🔗 Quick Links

- [GitHub Codespaces Documentation](https://docs.github.com/en/codespaces)
- [Personalizing with Dotfiles](https://docs.github.com/en/codespaces/customizing-your-codespace/personalizing-github-codespaces-for-your-account#dotfiles)
- [VS Code Extension Marketplace](https://marketplace.visualstudio.com/)
- [VS Code Settings Reference](https://code.visualstudio.com/docs/getstarted/settings)

## 💡 Tips and Best Practices

1. **Keep it fast**: Only install essential extensions to reduce startup time
2. **Test changes**: Always test in a new Codespace before committing
3. **Use comments**: Document your customizations for future reference
4. **Version control**: Track changes to understand what works best
5. **Backup settings**: Keep a backup of your dotfiles repository
6. **Share wisely**: Be cautious with private information in public repos

## 🎯 Common Use Cases

### Minimal Setup (Fast Start)
Just essential extensions and basic settings for quick development.

### Full Stack Development
Comprehensive setup with extensions for multiple languages and frameworks.

### Team Standardization
Shared dotfiles repository to ensure consistent development environments across a team.

### Personal Productivity
Highly customized environment with specific tools, aliases, and workflows.

## 🐛 Troubleshooting

### Extensions Not Installing
- Verify extension IDs are correct
- Check if VS Code CLI is available: `which code`
- Look for errors in Codespace creation logs

### Settings Not Applying
- Ensure Python is available in the Codespace
- Check settings file path is correct
- Verify JSON syntax in settings dictionary

### Script Not Running
- Confirm script path in GitHub settings matches your repo structure
- Check file permissions: `ls -l install.sh`
- Ensure file has Unix line endings (LF, not CRLF)

### Git Configuration Issues
- Verify git commands are correct
- Check for typos in email/name
- Ensure git is available: `which git`
