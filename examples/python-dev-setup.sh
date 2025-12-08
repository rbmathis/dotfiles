#!/usr/bin/env bash
# ==============================================================================
# Python Development Setup Example
# ==============================================================================
# This is an example configuration for Python developers.
# Copy relevant sections into your install.sh file.
# ==============================================================================

# Python-focused VS Code extensions
extensions=(
  # Core Python support
  "ms-python.python"                    # Python language support
  "ms-python.vscode-pylance"            # Fast Python language server
  "ms-python.debugpy"                   # Python debugger
  
  # Code quality
  "ms-python.black-formatter"           # Black code formatter
  "ms-python.flake8"                    # Flake8 linting
  "ms-python.isort"                     # Import sorting
  
  # Testing
  "littlefoxteam.vscode-python-test-adapter"  # Test explorer
  
  # Jupyter notebooks
  "ms-toolsai.jupyter"                  # Jupyter notebook support
  "ms-toolsai.jupyter-keymap"           # Jupyter keybindings
  "ms-toolsai.jupyter-renderers"        # Jupyter renderers
  
  # Data science
  "ms-python.vscode-pylance"            # Enhanced IntelliSense
  
  # Documentation
  "njpwerner.autodocstring"             # Auto-generate docstrings
  
  # Git & GitHub (if not already included)
  "GitHub.copilot"
  "GitHub.copilot-chat"
  "eamodio.gitlens"
)

# Python-specific VS Code settings
# Add these to the Python section in install.sh where settings are defined:
# settings = {
#     # Editor
#     "editor.formatOnSave": True,
#     "editor.codeActionsOnSave": {
#         "source.organizeImports": True
#     },
#     
#     # Python
#     "python.defaultInterpreterPath": "/usr/bin/python3",
#     "python.formatting.provider": "black",
#     "python.linting.enabled": True,
#     "python.linting.flake8Enabled": True,
#     "python.linting.pylintEnabled": False,
#     "python.testing.pytestEnabled": True,
#     "python.testing.unittestEnabled": False,
#     
#     # Jupyter
#     "jupyter.askForKernelRestart": False,
#     
#     # Terminal
#     "terminal.integrated.env.linux": {
#         "PYTHONDONTWRITEBYTECODE": "1"
#     }
# }

# Python tool installations
log_info "Installing Python development tools..."

# Upgrade pip
python3 -m pip install --upgrade pip

# Code formatting and linting
pip install --user black flake8 isort mypy pylint

# Testing frameworks
pip install --user pytest pytest-cov pytest-mock

# Common development libraries
pip install --user requests httpx pydantic

# Data science (optional - uncomment if needed)
# pip install --user numpy pandas matplotlib seaborn scikit-learn jupyter

log_success "Python development tools installed"

# Git configuration for Python projects
git config --global core.excludesfile ~/.gitignore_global
cat > ~/.gitignore_global <<'EOF'
# Python
__pycache__/
*.py[cod]
*$py.class
*.so
.Python
env/
venv/
ENV/
build/
develop-eggs/
dist/
downloads/
eggs/
.eggs/
lib/
lib64/
parts/
sdist/
var/
wheels/
*.egg-info/
.installed.cfg
*.egg

# Jupyter Notebook
.ipynb_checkpoints

# pytest
.pytest_cache/
.coverage
htmlcov/

# mypy
.mypy_cache/
.dmypy.json
dmypy.json

# IDEs
.vscode/
.idea/
*.swp
EOF

# Shell aliases for Python development
cat >> ~/.bashrc <<'EOF'
# Python aliases
alias python='python3'
alias pip='pip3'
alias py='python3'
alias venv='python3 -m venv'
alias activate='source venv/bin/activate'

# Testing shortcuts
alias pytest-cov='pytest --cov=. --cov-report=html'
alias pytest-watch='pytest-watch'

# Code quality
alias format='black . && isort .'
alias lint='flake8 . && mypy .'

# Virtual environment helpers
alias mkvenv='python3 -m venv venv && source venv/bin/activate && pip install --upgrade pip'
alias rmvenv='deactivate 2>/dev/null; rm -rf venv'
EOF

log_success "Python development environment configured"
