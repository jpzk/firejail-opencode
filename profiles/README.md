# FireJail Profiles for OpenCode

Security profiles for running OpenCode in sandboxed environments.

## Quick Start

```bash
# Copy profile to firejail config
cp profiles/development.profile ~/.config/firejail/

# Run opencode with profile
firejail --profile=development --whitelist=$HOME/projects opencode ~/projects/myapp
```

## Profiles

- **development.profile** - Full dev tools, network, git
- **restricted.profile** - Maximum security, no network
- **web-browsing.profile** - Network-enabled research
- **data-science.profile** - Python, R, Jupyter
- **base.profile** - Minimal baseline
- **custom-template.profile** - Customizable template

## Create Alias

```bash
echo 'alias opencode-dev="firejail --profile=development --whitelist=$HOME/projects opencode"' >> ~/.bashrc
```
