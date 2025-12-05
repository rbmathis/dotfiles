#!/usr/bin/env bash
set -euo pipefail

# Extensions to install automatically in every Codespace
extensions=(
  "RobbOwen.synthwave-vscode"
  "GitHub.copilot"
  "GitHub.copilot-chat"
  "GitHub.copilot-actions"
  "GitHub.vscode-github-actions"
)

# Install extensions (ignore errors if code is not available yet)
if command -v code >/dev/null 2>&1; then
  for ext in "${extensions[@]}"; do
    code --install-extension "$ext" >/dev/null 2>&1 || true
  done
fi

# Apply global VS Code remote settings
# This targets the Codespaces/VS Code Server settings location
settings_file="$HOME/.vscode-remote/data/Machine/settings.json"
SETTINGS_FILE="$settings_file" python - <<'PY'
import json, os, pathlib
settings_file = pathlib.Path(os.environ["SETTINGS_FILE"])
settings_file.parent.mkdir(parents=True, exist_ok=True)
settings = {
    "workbench.colorTheme": "SynthWave '84",
    "workbench.sideBar.location": "right"
}

existing = {}
if settings_file.exists():
    try:
        existing = json.loads(settings_file.read_text())
    except Exception:
        existing = {}

existing.update(settings)
settings_file.write_text(json.dumps(existing, indent=2))
PY
