# Dotfiles for GitHub Codespaces

A carefully crafted dotfiles repository that automatically sets up your GitHub Codespaces environment with VS Code extensions, themes, and custom configurations.

## 🚀 Quick Start

1. **Fork or use this repository** as your personal dotfiles repo
2. **Configure GitHub Codespaces** to use your dotfiles:
   - Go to [GitHub Settings → Codespaces → Dotfiles](https://github.com/settings/codespaces)
   - Set your dotfiles repository (e.g., `github.com/yourusername/dotfiles`)
   - Set install script path: `dotfiles-template/install.sh`
3. **Create a new Codespace** - your dotfiles will be automatically applied!

## 📋 What's Included

### VS Code Extensions
- **SynthWave '84** - A beautiful retro-wave color theme
- **GitHub Copilot** - AI-powered code completion
- **GitHub Copilot Chat** - Conversational AI assistant
- **GitHub Copilot Actions** - Quick actions powered by Copilot
- **GitHub Actions** - Workflow management directly in VS Code

### VS Code Settings
- Color theme: SynthWave '84
- Side bar location: Right side
- Settings are merged with existing configuration (non-destructive)

## 📁 Repository Structure

```
.
├── README.md                    # This file
├── dotfiles-template/
│   ├── install.sh              # Installation script
│   └── README.md               # Template-specific documentation
```

## 🛠️ Customization

### Adding More Extensions

Edit `dotfiles-template/install.sh` and add extension IDs to the `extensions` array:

```bash
extensions=(
  "RobbOwen.synthwave-vscode"
  "GitHub.copilot"
  "GitHub.copilot-chat"
  "GitHub.copilot-actions"
  "GitHub.vscode-github-actions"
  "your.extension-id"  # Add your extensions here
)
```

Find extension IDs on the [VS Code Marketplace](https://marketplace.visualstudio.com/).

### Customizing Settings

Modify the `settings` dictionary in the Python section of `install.sh`:

```python
settings = {
    "workbench.colorTheme": "SynthWave '84",
    "workbench.sideBar.location": "right",
    "editor.fontSize": 14,  # Add your custom settings
    "editor.fontFamily": "Fira Code"
}
```

### Adding Shell Customizations

Add shell aliases, git configurations, or other setup commands at the end of `install.sh`:

```bash
# Git configuration
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"

# Shell aliases
echo 'alias gs="git status"' >> ~/.bashrc
echo 'alias gp="git pull"' >> ~/.bashrc
```

## 🔧 Advanced Usage

### Using as a Template

You can use this repository as a template for your own dotfiles:

```bash
# Using GitHub CLI
gh repo create yourusername/dotfiles --template rbmathis/dotfiles --private --clone
cd dotfiles

# Make your customizations
nano dotfiles-template/install.sh

# Commit and push
git add .
git commit -m "Customize dotfiles"
git push
```

### Testing Locally

You can test the installation script locally (requires VS Code CLI):

```bash
cd dotfiles-template
chmod +x install.sh
./install.sh
```

### Manual Installation

If you prefer manual installation or want to use these dotfiles outside of Codespaces:

```bash
git clone https://github.com/yourusername/dotfiles.git ~/.dotfiles
cd ~/.dotfiles/dotfiles-template
chmod +x install.sh
./install.sh
```

## 📖 How It Works

When you create or rebuild a Codespace with dotfiles configured:

1. GitHub automatically clones your dotfiles repository to `~/.dotfiles`
2. GitHub looks for and executes the installation script you specified
3. The script installs VS Code extensions using the `code` CLI
4. The script merges your custom settings into VS Code's configuration
5. Your Codespace is ready with your preferred setup!

## 🤝 Contributing

Contributions are welcome! Here are some ways you can contribute:

- Report bugs or issues
- Suggest new features or extensions
- Improve documentation
- Share your customizations

Please feel free to open an issue or submit a pull request.

## 📝 License

This project is open source and available under the [MIT License](LICENSE).

## 🔗 Resources

- [GitHub Codespaces Documentation](https://docs.github.com/en/codespaces)
- [Personalizing Codespaces with Dotfiles](https://docs.github.com/en/codespaces/customizing-your-codespace/personalizing-github-codespaces-for-your-account#dotfiles)
- [VS Code Extension Marketplace](https://marketplace.visualstudio.com/)
- [VS Code Settings Reference](https://code.visualstudio.com/docs/getstarted/settings)

## ⭐ Acknowledgments

Built as a template for quickly setting up personalized GitHub Codespaces environments.
