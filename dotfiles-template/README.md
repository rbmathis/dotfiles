# Dotfiles template for Codespaces

Use this template to create your own dotfiles repository so every Codespace you open installs SynthWave '84, GitHub Copilot extensions, and applies your preferred UI defaults.

## How to use

1. Create a new public or private repo, e.g. `github.com/<you>/dotfiles`.
2. Copy the contents of this `dotfiles-template` folder into that repo root.
3. Make `install.sh` executable: `chmod +x install.sh`.
4. Push the repo to GitHub.
5. In GitHub: Settings → Codespaces → Dotfiles, set your dotfiles repo to `github.com/<you>/dotfiles`. Optional: set the script name to `install.sh`.
6. Create or reopen a Codespace; GitHub will clone your dotfiles into `~/.dotfiles` and run `install.sh`.

## What install.sh does

- Installs VS Code extensions: SynthWave '84 (`RobbOwen.synthwave-vscode`), GitHub Copilot (`GitHub.copilot`), Copilot Chat (`GitHub.copilot-chat`), Copilot Actions (`GitHub.copilot-actions`), and GitHub Actions (`GitHub.vscode-github-actions`).
- Sets global VS Code remote settings to use SynthWave '84 and place the Side Bar on the right.
- Merges into existing settings instead of overwriting the whole file.

## Tweaks

- Add more extensions to the `extensions` array in `install.sh`.
- Add more settings by updating the `settings` dict in `install.sh`.
- Add shell aliases or other setup steps inside `install.sh` (e.g., git config, prompt, tools).

## Create the dotfiles repo quickly (with GitHub CLI)

If you have `gh` authenticated:

```bash
gh repo create rbmathis/dotfiles --private --clone
cd dotfiles
cp -r /workspaces/TechWorkshop-L300-GitHub-Copilot-and-platform/dotfiles-template/* .
chmod +x install.sh
git add .
git commit -m "Add Codespaces dotfiles"
git push -u origin main
```

Then set the repo in GitHub → Settings → Codespaces → Dotfiles (script name `install.sh`).

## Verify

After the Codespace starts, open Command Palette → "Preferences: Color Theme" and confirm SynthWave '84 is selected. The Side Bar should be on the right.
