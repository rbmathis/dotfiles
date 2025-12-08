# Dotfiles Examples

This directory contains example configurations you can use to customize your dotfiles setup.

## Available Examples

### 1. Python Development Setup
**File**: `python-dev-setup.sh`

A complete setup for Python development including:
- Python-specific VS Code extensions
- Code formatting and linting tools
- Common Python packages
- Git configuration for Python projects

### 2. Web Development Setup
**File**: `web-dev-setup.sh`

Frontend and full-stack web development:
- JavaScript/TypeScript extensions
- Node.js tools and package managers
- Code formatters and linters
- Browser debugging tools

### 3. DevOps/Cloud Setup
**File**: `devops-setup.sh`

Infrastructure and cloud development:
- Docker and Kubernetes extensions
- Terraform and IaC tools
- Cloud provider CLIs
- Container management utilities

## How to Use These Examples

1. **Review the example** that matches your needs
2. **Copy relevant sections** into your `install.sh`
3. **Customize** extension lists and settings
4. **Test** in a new Codespace
5. **Iterate** based on your workflow

## Combining Examples

You can mix and match from multiple examples:

```bash
# In your install.sh, combine extension arrays
extensions=(
  # Base extensions
  "RobbOwen.synthwave-vscode"
  "GitHub.copilot"
  
  # From python-dev-setup.sh
  "ms-python.python"
  "ms-python.vscode-pylance"
  
  # From web-dev-setup.sh
  "dbaeumer.vscode-eslint"
  "esbenp.prettier-vscode"
  
  # From devops-setup.sh
  "ms-azuretools.vscode-docker"
)
```

## Contributing Examples

Have a great setup you'd like to share? Consider:
1. Creating a new example file
2. Documenting what it includes
3. Testing it in a fresh Codespace
4. Submitting a pull request

## Tips

- Start minimal and add extensions as you need them
- Comment your customizations for future reference
- Keep track of which extensions you actually use
- Remove unused extensions to speed up Codespace startup
