#!/usr/bin/env bash
# ==============================================================================
# Web Development Setup Example
# ==============================================================================
# This is an example configuration for web developers (frontend/fullstack).
# Copy relevant sections into your install.sh file.
# ==============================================================================

# Web development VS Code extensions
extensions=(
  # JavaScript/TypeScript
  "dbaeumer.vscode-eslint"              # ESLint
  "esbenp.prettier-vscode"              # Prettier code formatter
  "ms-vscode.vscode-typescript-next"    # Latest TypeScript
  
  # Frameworks
  "Vue.volar"                           # Vue.js support
  "svelte.svelte-vscode"                # Svelte support
  "bradlc.vscode-tailwindcss"           # Tailwind CSS IntelliSense
  
  # HTML/CSS
  "ecmel.vscode-html-css"               # HTML/CSS support
  "formulahendry.auto-rename-tag"       # Auto rename HTML tags
  "zignd.html-css-class-completion"     # CSS class completion
  
  # Package managers
  "christian-kohler.npm-intellisense"   # NPM IntelliSense
  "mskelton.npm-outdated"               # NPM outdated packages
  
  # Testing
  "Orta.vscode-jest"                    # Jest test runner
  "hbenl.vscode-test-explorer"          # Test explorer
  
  # Debugging
  "msjsdiag.debugger-for-chrome"        # Chrome debugger
  "firefox-devtools.vscode-firefox-debug"  # Firefox debugger
  
  # API Development
  "humao.rest-client"                   # REST client
  "rangav.vscode-thunder-client"        # Thunder Client
  
  # Git & GitHub
  "GitHub.copilot"
  "GitHub.copilot-chat"
  "eamodio.gitlens"
  
  # Utilities
  "wix.vscode-import-cost"              # Import cost indicator
  "christian-kohler.path-intellisense"  # Path autocomplete
)

# Web development VS Code settings
# Add these to the Python section in install.sh where settings are defined:
# settings = {
#     # Editor
#     "editor.formatOnSave": True,
#     "editor.defaultFormatter": "esbenp.prettier-vscode",
#     "editor.codeActionsOnSave": {
#         "source.fixAll.eslint": True,
#         "source.organizeImports": True
#     },
#     "editor.tabSize": 2,
#     "editor.wordWrap": "on",
#     "editor.bracketPairColorization.enabled": True,  # Native bracket colorization
#     
#     # Files
#     "files.associations": {
#         "*.jsx": "javascriptreact",
#         "*.tsx": "typescriptreact"
#     },
#     "files.exclude": {
#         "**/node_modules": True,
#         "**/dist": True,
#         "**/.next": True
#     },
#     
#     # ESLint
#     "eslint.validate": [
#         "javascript",
#         "javascriptreact",
#         "typescript",
#         "typescriptreact",
#         "vue"
#     ],
#     
#     # Prettier
#     "prettier.singleQuote": True,
#     "prettier.trailingComma": "es5",
#     "prettier.semi": True,
#     
#     # TypeScript
#     "typescript.updateImportsOnFileMove.enabled": "always",
#     "javascript.updateImportsOnFileMove.enabled": "always",
#     
#     # Emmet
#     "emmet.includeLanguages": {
#         "javascript": "javascriptreact",
#         "typescript": "typescriptreact"
#     }
# }

# Node.js and web development tools
log_info "Installing Node.js and web development tools..."

# Install Node Version Manager (NVM) if not present
if ! command -v nvm >/dev/null 2>&1; then
  log_info "Installing NVM..."
  curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
  
  export NVM_DIR="$HOME/.nvm"
  [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
  
  # Install latest LTS Node.js
  nvm install --lts
  nvm use --lts
  log_success "NVM and Node.js LTS installed"
fi

# Global NPM packages
log_info "Installing global npm packages..."
npm install -g \
  typescript \
  ts-node \
  nodemon \
  npm-check-updates \
  serve \
  http-server \
  create-react-app \
  @vue/cli \
  @angular/cli \
  vite

log_success "Global npm packages installed"

# Yarn (alternative package manager)
if ! command -v yarn >/dev/null 2>&1; then
  npm install -g yarn
  log_success "Yarn installed"
fi

# Git configuration for web projects
git config --global core.excludesfile ~/.gitignore_global
cat > ~/.gitignore_global <<'EOF'
# Dependencies
node_modules/
.pnp/
.pnp.js

# Testing
coverage/
.nyc_output/

# Production
build/
dist/
.next/
out/

# Misc
.DS_Store
*.log
npm-debug.log*
yarn-debug.log*
yarn-error.log*

# Environment
.env
.env.local
.env.development.local
.env.test.local
.env.production.local

# IDE
.vscode/
.idea/
*.swp
*.swo

# Cache
.cache/
.parcel-cache/
.eslintcache
EOF

# Shell aliases for web development
cat >> ~/.bashrc <<'EOF'
# Node/NPM aliases
alias ni='npm install'
alias nid='npm install --save-dev'
alias nig='npm install -g'
alias nr='npm run'
alias ns='npm start'
alias nt='npm test'
alias nb='npm run build'
alias nup='npm-check-updates -u && npm install'

# Yarn aliases
alias yi='yarn install'
alias ya='yarn add'
alias yad='yarn add --dev'
alias yr='yarn run'
alias ys='yarn start'
alias yt='yarn test'
alias yb='yarn build'
alias yup='yarn upgrade-interactive --latest'

# Git aliases for web projects
alias gs='git status'
alias gco='git checkout'
alias gcb='git checkout -b'
alias gp='git pull'
alias gps='git push'

# Development servers
alias serve='npx serve -p 3000'
alias http='npx http-server -p 8080'

# Quick project initialization
alias react-app='npx create-react-app'
alias vite-app='npm create vite@latest'
alias next-app='npx create-next-app@latest'

# Package management
alias clean-deps='rm -rf node_modules package-lock.json yarn.lock && npm install'
EOF

log_success "Web development environment configured"
