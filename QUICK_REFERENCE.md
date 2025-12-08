# Quick Reference Guide

A handy cheat sheet for using and customizing your dotfiles.

## 🚀 Setup (5 Minutes)

1. Fork this repository
2. Go to [GitHub Settings → Codespaces → Dotfiles](https://github.com/settings/codespaces)
3. Set repository: `github.com/yourusername/dotfiles`
4. Set script path: `dotfiles-template/install.sh`
5. Create a Codespace!

## 📝 Common Customizations

### Add an Extension

1. Find the extension ID in VS Code (right-click → "Copy Extension ID")
2. Edit `dotfiles-template/install.sh`
3. Add to the `extensions` array:
   ```bash
   extensions=(
     # ... existing extensions
     "publisher.extension-name"  # Add this line
   )
   ```

### Change VS Code Settings

Edit the Python section in `install.sh`:
```python
settings = {
    "workbench.colorTheme": "Your Theme",
    "editor.fontSize": 16,  # Your preferences
    # ... more settings
}
```

### Add Git Configuration

Uncomment the Git section in `install.sh`:
```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

### Add Shell Aliases

Uncomment the aliases section in `install.sh`:
```bash
cat >> ~/.bashrc <<'EOF'
alias gs='git status'
# ... more aliases
EOF
```

## 🔧 Troubleshooting

### Extensions Not Installing

```bash
# In Codespace terminal
code --list-extensions  # Check what's installed
code --install-extension EXTENSION_ID  # Install manually
```

### Settings Not Applied

```bash
# Check settings file
cat ~/.vscode-remote/data/Machine/settings.json

# Re-run installation
~/.dotfiles/dotfiles-template/install.sh
```

### Script Errors

```bash
# Check syntax
bash -n ~/.dotfiles/dotfiles-template/install.sh

# Run with debugging
bash -x ~/.dotfiles/dotfiles-template/install.sh
```

## 📦 Using Examples

### Python Developer

```bash
# Copy Python example sections to your install.sh
cat examples/python-dev-setup.sh >> dotfiles-template/install.sh
```

### Web Developer

```bash
# Copy Web example sections to your install.sh
cat examples/web-dev-setup.sh >> dotfiles-template/install.sh
```

### DevOps Engineer

```bash
# Copy DevOps example sections to your install.sh
cat examples/devops-setup.sh >> dotfiles-template/install.sh
```

## 🎨 Popular Extensions

### General Development
```bash
"eamodio.gitlens"                    # Git supercharged
"usernamehw.errorlens"               # Inline errors
"aaron-bond.better-comments"         # Colored comments
"PKief.material-icon-theme"          # File icons
```

### Python
```bash
"ms-python.python"                   # Python support
"ms-python.vscode-pylance"           # Fast language server
"ms-toolsai.jupyter"                 # Jupyter notebooks
```

### JavaScript/TypeScript
```bash
"dbaeumer.vscode-eslint"             # ESLint
"esbenp.prettier-vscode"             # Prettier
"ms-vscode.vscode-typescript-next"   # Latest TypeScript
```

### DevOps
```bash
"ms-azuretools.vscode-docker"        # Docker
"ms-kubernetes-tools.vscode-kubernetes-tools"  # Kubernetes
"hashicorp.terraform"                # Terraform
```

## ⚙️ Useful Settings

### Editor
```python
"editor.fontSize": 14,
"editor.fontFamily": "Fira Code",
"editor.fontLigatures": True,
"editor.minimap.enabled": False,
"editor.tabSize": 2,
"editor.wordWrap": "on",
"editor.formatOnSave": True,
```

### Workbench
```python
"workbench.colorTheme": "Your Theme",
"workbench.iconTheme": "material-icon-theme",
"workbench.sideBar.location": "right",
"workbench.startupEditor": "none",
```

### Terminal
```python
"terminal.integrated.fontSize": 13,
"terminal.integrated.cursorBlinking": True,
"terminal.integrated.defaultProfile.linux": "bash",
```

### Files
```python
"files.autoSave": "afterDelay",
"files.autoSaveDelay": 1000,
"files.trimTrailingWhitespace": True,
"files.insertFinalNewline": True,
```

## 🎯 Quick Commands

### In Your Dotfiles Repo
```bash
# Test installation locally
cd dotfiles-template && ./install.sh

# Check syntax
bash -n install.sh

# Make executable
chmod +x install.sh

# View structure
tree -L 2

# Check changes
git status
git diff
```

### In a Codespace
```bash
# List installed extensions
code --list-extensions

# Check VS Code version
code --version

# View settings
cat ~/.vscode-remote/data/Machine/settings.json

# Re-run dotfiles
~/.dotfiles/dotfiles-template/install.sh

# Update dotfiles
cd ~/.dotfiles && git pull && ./dotfiles-template/install.sh
```

## 🔗 Useful Links

- [VS Code Extension Marketplace](https://marketplace.visualstudio.com/)
- [VS Code Settings Reference](https://code.visualstudio.com/docs/getstarted/settings)
- [GitHub Codespaces Docs](https://docs.github.com/en/codespaces)
- [Dotfiles Guide](https://dotfiles.github.io/)

## 💡 Pro Tips

1. **Start Minimal**: Add extensions as you need them
2. **Test Changes**: Create a test Codespace before committing
3. **Use Comments**: Document why you added each extension
4. **Keep Updated**: Review your setup every few months
5. **Share Examples**: Contribute back useful configurations
6. **Check Logs**: Look at Codespace creation logs for errors
7. **Backup Settings**: Keep a backup of your working configuration

## 📱 Quick Actions

| Action | Command |
|--------|---------|
| List extensions | `code --list-extensions` |
| Install extension | `code --install-extension EXTENSION_ID` |
| Uninstall extension | `code --uninstall-extension EXTENSION_ID` |
| Open settings | `code ~/.vscode-remote/data/Machine/settings.json` |
| Reload window | `Ctrl+Shift+P` → "Reload Window" |
| Check git config | `git config --list` |
| View shell config | `cat ~/.bashrc` |

## ❓ Need Help?

- Check the main [README.md](README.md) for detailed documentation
- Review [RECOMMENDATIONS.md](RECOMMENDATIONS.md) for improvement ideas
- See [CONTRIBUTING.md](CONTRIBUTING.md) for contribution guidelines
- Open an [issue](https://github.com/rbmathis/dotfiles/issues) for bugs
- Start a [discussion](https://github.com/rbmathis/dotfiles/discussions) for questions

---

**Quick Start Summary**: Fork → Configure → Create Codespace → Enjoy!
