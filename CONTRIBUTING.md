# Contributing to Dotfiles

Thank you for your interest in contributing to this dotfiles repository! This document provides guidelines and instructions for contributing.

## 🤝 How to Contribute

### Reporting Issues

If you encounter any problems or have suggestions:

1. Check if the issue already exists in the [Issues](https://github.com/rbmathis/dotfiles/issues) section
2. If not, create a new issue with:
   - A clear, descriptive title
   - Detailed description of the issue or suggestion
   - Steps to reproduce (for bugs)
   - Expected vs actual behavior
   - Your environment (OS, VS Code version, etc.)

### Suggesting Enhancements

Have an idea for a new feature or improvement?

1. Open an issue with the label "enhancement"
2. Describe your suggestion in detail
3. Explain why this enhancement would be useful
4. Provide examples if applicable

### Submitting Pull Requests

1. **Fork the repository** and create your branch from `main`:
   ```bash
   git checkout -b feature/your-feature-name
   ```

2. **Make your changes**:
   - Follow the existing code style
   - Add comments for complex logic
   - Update documentation if needed

3. **Test your changes**:
   - Ensure the install script works correctly
   - Test in a fresh Codespace if possible
   - Verify no breaking changes to existing functionality

4. **Commit your changes**:
   ```bash
   git commit -m "Add: Brief description of your change"
   ```
   
   Use conventional commit prefixes:
   - `Add:` for new features
   - `Fix:` for bug fixes
   - `Update:` for updates to existing features
   - `Docs:` for documentation changes
   - `Refactor:` for code refactoring

5. **Push to your fork**:
   ```bash
   git push origin feature/your-feature-name
   ```

6. **Open a Pull Request**:
   - Provide a clear title and description
   - Reference any related issues
   - Explain what changes were made and why

## 📋 Guidelines

### Code Style

- Use consistent indentation (2 or 4 spaces)
- Add comments for non-obvious code
- Keep functions focused and small
- Use meaningful variable names

### Shell Scripts

- Include error handling with `set -euo pipefail`
- Check if commands exist before using them
- Provide helpful error messages
- Use quotes around variables

### Documentation

- Keep README files up to date
- Document all configuration options
- Provide examples for customizations
- Use clear, concise language

### VS Code Extensions

When adding new extensions:
- Ensure they're stable and well-maintained
- Verify they work in Codespaces
- Add a brief description in comments
- Consider if they benefit most users

## 🔍 Testing

Before submitting a PR:

1. Test the installation script:
   ```bash
   cd dotfiles-template
   chmod +x install.sh
   ./install.sh
   ```

2. Verify in a Codespace:
   - Extensions install correctly
   - Settings apply properly
   - No errors in the output

3. Check for breaking changes:
   - Existing configurations still work
   - Script remains backward compatible

## 📝 Documentation Updates

When making changes:
- Update relevant README sections
- Add examples for new features
- Update the CHANGELOG.md
- Keep documentation in sync with code

## 🚀 Sharing Your Customizations

Have a great customization that others might find useful?

1. Create an issue or discussion to share it
2. Consider if it should be:
   - Added to the default template
   - Documented as an optional customization
   - Shared as an example in the README

## 💬 Questions?

If you have questions about contributing:
- Open a discussion in the repository
- Comment on existing issues
- Reach out to the maintainers

## 🙏 Thank You!

Every contribution, no matter how small, helps make this project better for everyone. Thank you for taking the time to contribute!
