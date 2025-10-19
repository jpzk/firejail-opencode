# Development FireJail profile for OpenCode
# Permissive profile for full-stack development
# Allows compilers, interpreters, package managers, and network access

include /etc/firejail/disable-common.inc

caps.drop all
nonewprivs
nodvd
nosound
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
noblacklist ${HOME}/.git-credentials

noblacklist ${HOME}/.npm
noblacklist ${HOME}/.npmrc
noblacklist ${HOME}/.node-gyp
noblacklist ${HOME}/.nvm
noblacklist ${HOME}/.yarn
noblacklist ${HOME}/.yarn-config
noblacklist ${HOME}/.yarncache
noblacklist ${HOME}/.yarnrc
noblacklist ${HOME}/.local/share/pnpm

noblacklist ${HOME}/.cargo
noblacklist ${HOME}/.rustup

noblacklist ${HOME}/.python-history
noblacklist ${HOME}/.python_history
noblacklist ${HOME}/.pythonhist
noblacklist ${HOME}/.pylint.d

noblacklist ${HOME}/.bundle

noblacklist ${HOME}/.gradle
noblacklist ${HOME}/.java
noblacklist ${HOME}/.sbt
noblacklist ${HOME}/.ivy2

noblacklist ${HOME}/.local/bin
noblacklist ${HOME}/.local/lib
noblacklist ${HOME}/.local/share

noblacklist /usr/bin
noblacklist /usr/lib
noblacklist /usr/share

whitelist ~/.opencode
whitelist ~/.local/share/opencode
whitelist ~/.cache
whitelist ~/.config
whitelist ~/.gitconfig
whitelist ~/.git-credentials
whitelist ~/.ssh

read-only ~/.opencode
read-only ~/.local/share/opencode
