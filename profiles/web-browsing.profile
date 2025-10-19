# Web Browsing FireJail profile for OpenCode
# For web research, testing, or network-enabled development
# Allows network access and web tools

include /etc/firejail/disable-common.inc

caps.drop all
nonewprivs
nodvd
notv
novideo
seccomp

noexec /tmp

noblacklist ${HOME}/.opencode
noblacklist ${HOME}/.local/share/opencode
noblacklist ${HOME}/.cache
noblacklist ${HOME}/.config

noblacklist ${HOME}/.config/git
noblacklist ${HOME}/.gitconfig

noblacklist ${HOME}/.npm
noblacklist ${HOME}/.node-gyp
noblacklist ${HOME}/.nvm

noblacklist ${HOME}/.local/bin
noblacklist ${HOME}/.local/share

whitelist ~/.opencode
whitelist ~/.local/share/opencode
whitelist ~/.cache
whitelist ~/.config
whitelist ~/.gitconfig
whitelist ~/Downloads

read-only ~/.opencode
read-only ~/.local/share/opencode
