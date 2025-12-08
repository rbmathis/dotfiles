#!/usr/bin/env bash
# ==============================================================================
# DevOps and Cloud Development Setup Example
# ==============================================================================
# This is an example configuration for DevOps engineers and cloud developers.
# Copy relevant sections into your install.sh file.
# ==============================================================================

# DevOps/Cloud VS Code extensions
extensions=(
  # Docker & Containers
  "ms-azuretools.vscode-docker"         # Docker support
  "ms-vscode-remote.remote-containers"  # Dev containers
  
  # Kubernetes
  "ms-kubernetes-tools.vscode-kubernetes-tools"  # Kubernetes
  "redhat.vscode-yaml"                  # YAML support
  
  # Infrastructure as Code
  "hashicorp.terraform"                 # Terraform
  "hashicorp.hcl"                       # HCL syntax
  "redhat.vscode-xml"                   # XML support
  
  # Cloud Providers
  "amazonwebservices.aws-toolkit-vscode"  # AWS Toolkit
  "ms-azuretools.vscode-azureresourcegroups"  # Azure
  "GoogleCloudTools.cloudcode"          # Google Cloud
  
  # CI/CD
  "GitHub.vscode-github-actions"        # GitHub Actions
  "GitLab.gitlab-workflow"              # GitLab CI/CD
  "jenkins-x.vscode-jx-tools"           # Jenkins X
  
  # Scripting
  "ms-vscode.powershell"                # PowerShell
  "timonwong.shellcheck"                # Shell script linting
  
  # Monitoring & Logs
  "humao.rest-client"                   # API testing
  "hediet.vscode-drawio"                # Draw.io diagrams
  
  # Security
  "snyk-security.snyk-vulnerability-scanner"  # Snyk security
  
  # Git & GitHub
  "GitHub.copilot"
  "GitHub.copilot-chat"
  "eamodio.gitlens"
)

# DevOps VS Code settings
# Add these to the Python section in install.sh where settings are defined:
# settings = {
#     # Editor
#     "editor.formatOnSave": True,
#     "editor.renderWhitespace": "boundary",
#     "editor.rulers": [80, 120],
#     
#     # Files
#     "files.associations": {
#         "*.yaml": "yaml",
#         "*.yml": "yaml",
#         "Dockerfile*": "dockerfile",
#         "*.tf": "terraform",
#         "*.tfvars": "terraform"
#     },
#     "files.trimTrailingWhitespace": True,
#     "files.insertFinalNewline": True,
#     
#     # Terminal
#     "terminal.integrated.defaultProfile.linux": "bash",
#     
#     # YAML
#     "yaml.schemas": {
#         "https://json.schemastore.org/github-workflow.json": ".github/workflows/*.yml",
#         "https://json.schemastore.org/kustomization.json": "kustomization.yaml",
#         "https://json.schemastore.org/chart.json": "Chart.yaml"
#     },
#     
#     # Docker
#     "docker.languageserver.formatter.ignoreMultilineInstructions": True,
#     
#     # Terraform
#     "terraform.languageServer.enable": True,
#     "terraform.experimentalFeatures.validateOnSave": True
# }

# DevOps tools installation
log_info "Installing DevOps and cloud tools..."

# Docker (if not already installed)
if ! command -v docker >/dev/null 2>&1; then
  log_info "Docker not found. Install manually or uncomment the installation line below"
  # curl -fsSL https://get.docker.com | sh
fi

# Docker Compose
if ! command -v docker-compose >/dev/null 2>&1; then
  log_info "Installing Docker Compose..."
  sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
  sudo chmod +x /usr/local/bin/docker-compose
  log_success "Docker Compose installed"
fi

# Kubectl (Kubernetes CLI)
if ! command -v kubectl >/dev/null 2>&1; then
  log_info "Installing kubectl..."
  curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
  sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl
  rm kubectl
  log_success "kubectl installed"
fi

# Helm (Kubernetes package manager)
if ! command -v helm >/dev/null 2>&1; then
  log_info "Installing Helm..."
  curl https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash
  log_success "Helm installed"
fi

# Terraform
if ! command -v terraform >/dev/null 2>&1; then
  log_info "Installing Terraform..."
  wget -O- https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
  echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
  sudo apt update && sudo apt install -y terraform
  log_success "Terraform installed"
fi

# AWS CLI
if ! command -v aws >/dev/null 2>&1; then
  log_info "Installing AWS CLI..."
  curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
  unzip -q awscliv2.zip
  sudo ./aws/install
  rm -rf aws awscliv2.zip
  log_success "AWS CLI installed"
fi

# Azure CLI (optional - uncomment if needed)
# if ! command -v az >/dev/null 2>&1; then
#   log_info "Installing Azure CLI..."
#   curl -sL https://aka.ms/InstallAzureCLIDeb | sudo bash
#   log_success "Azure CLI installed"
# fi

# Google Cloud SDK (optional - uncomment if needed)
# if ! command -v gcloud >/dev/null 2>&1; then
#   log_info "Installing Google Cloud SDK..."
#   echo "deb [signed-by=/usr/share/keyrings/cloud.google.gpg] https://packages.cloud.google.com/apt cloud-sdk main" | sudo tee -a /etc/apt/sources.list.d/google-cloud-sdk.list
#   curl https://packages.cloud.google.com/apt/doc/apt-key.gpg | sudo apt-key --keyring /usr/share/keyrings/cloud.google.gpg add -
#   sudo apt-get update && sudo apt-get install -y google-cloud-sdk
#   log_success "Google Cloud SDK installed"
# fi

# k9s (Kubernetes CLI manager)
if ! command -v k9s >/dev/null 2>&1; then
  log_info "Installing k9s..."
  curl -sS https://webinstall.dev/k9s | bash
  log_success "k9s installed"
fi

log_success "DevOps tools installed"

# Git configuration for DevOps projects
git config --global core.excludesfile ~/.gitignore_global
cat > ~/.gitignore_global <<'EOF'
# Terraform
.terraform/
*.tfstate
*.tfstate.*
crash.log
*.tfvars
override.tf
override.tf.json
*_override.tf
*_override.tf.json

# Kubernetes
kubeconfig
*.kubeconfig

# Docker
.dockerignore

# Cloud provider credentials
.aws/
.azure/
.gcloud/

# IDE
.vscode/
.idea/
*.swp

# OS
.DS_Store
Thumbs.db

# Logs
*.log
EOF

# Shell aliases for DevOps
cat >> ~/.bashrc <<'EOF'
# Docker aliases
alias d='docker'
alias dc='docker-compose'
alias dps='docker ps'
alias dimg='docker images'
alias dstop='docker stop $(docker ps -q)'
alias drm='docker rm $(docker ps -aq)'
alias drmi='docker rmi $(docker images -q)'
alias dprune='docker system prune -af'
alias dlogs='docker logs -f'
alias dexec='docker exec -it'

# Kubernetes aliases
alias k='kubectl'
alias kgp='kubectl get pods'
alias kgs='kubectl get svc'
alias kgd='kubectl get deployments'
alias kgn='kubectl get nodes'
alias kdp='kubectl describe pod'
alias kds='kubectl describe service'
alias kdd='kubectl describe deployment'
alias klogs='kubectl logs -f'
alias kexec='kubectl exec -it'
alias kctx='kubectl config use-context'

# Helm aliases
alias h='helm'
alias hls='helm list'
alias hi='helm install'
alias hu='helm upgrade'
alias hd='helm delete'

# Terraform aliases
alias tf='terraform'
alias tfi='terraform init'
alias tfp='terraform plan'
alias tfa='terraform apply'
alias tfd='terraform destroy'
alias tfv='terraform validate'
alias tff='terraform fmt'

# AWS aliases
alias awsls='aws s3 ls'
alias awsprofile='export AWS_PROFILE='
alias awsregion='export AWS_REGION='

# Git aliases
alias gs='git status'
alias gp='git pull'
alias gps='git push'
alias gco='git checkout'
alias gb='git branch'

# System monitoring
alias ports='netstat -tulanp'
alias meminfo='free -m -l -t'
alias cpuinfo='lscpu'

# Quick actions
alias reload='source ~/.bashrc'
EOF

log_success "DevOps environment configured"
