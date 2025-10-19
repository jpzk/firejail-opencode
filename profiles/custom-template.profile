# Custom Template FireJail profile for OpenCode
# Copy and customize this template for your specific needs
# 
# Usage:
#   1. Copy this file: cp custom-template.profile my-custom.profile
#   2. Modify the settings below to match your requirements
#   3. Use it: firejail --profile=my-custom.profile --whitelist=/path/to/workspace opencode

# Include common security settings
include /etc/firejail/disable-common.inc

# Uncomment to disable development tools (compilers, interpreters)
#include /etc/firejail/disable-devel.inc
#include /etc/firejail/disable-interpreters.inc

# Drop all Linux capabilities (recommended)
caps.drop all

# Prevent privilege escalation (recommended)
nonewprivs

# Enable seccomp syscall filtering (recommended)
seccomp

# Disable hardware access (customize as needed)
nodvd
nosound
notv
novideo
#noinput

# Network settings (uncomment one)
# For no network access:
#net none
#netfilter
# For network access: (leave commented)

# Filesystem execution settings
noexec /tmp
# Uncomment to prevent execution in home directory:
#noexec ${HOME}

# OpenCode essentials (always needed)
noblacklist ${HOME}/.opencode
noblacklist ${HOME}/.local/share/opencode
noblacklist ${HOME}/.cache
noblacklist ${HOME}/.config

# Add your custom directories to whitelist
# Example: Git configuration
#noblacklist ${HOME}/.config/git
#noblacklist ${HOME}/.gitconfig

# Example: Node.js development
#noblacklist ${HOME}/.npm
#noblacklist ${HOME}/.node-gyp
#noblacklist ${HOME}/.nvm

# Example: Python development
#noblacklist ${HOME}/.python-history
#noblacklist ${HOME}/.pylint.d

# Whitelist directories (add workspace paths via command line --whitelist flag)
whitelist ~/.opencode
whitelist ~/.local/share/opencode
whitelist ~/.cache
whitelist ~/.config

# Make OpenCode config read-only for safety
read-only ~/.opencode
read-only ~/.local/share/opencode

# Add custom whitelists here
# Example:
#whitelist ~/projects
#whitelist ~/data
