# Restricted FireJail profile for OpenCode
# Maximum security for code review, reading, or untrusted environments
# No network access, no execution, read-only where possible

include /etc/firejail/disable-common.inc
include /etc/firejail/disable-devel.inc
include /etc/firejail/disable-exec.inc
include /etc/firejail/disable-interpreters.inc

caps.drop all
netfilter
net none
nodvd
nogroups
noinput
nonewprivs
nosound
notv
novideo
noroot
seccomp

private-dev
private-tmp

noexec ${HOME}
noexec /tmp

whitelist ~/.opencode
whitelist ~/.local/share/opencode
whitelist ~/.cache
whitelist ~/.config

read-only ~/.opencode
read-only ~/.local/share/opencode
read-only ~/.cache
read-only ~/.config
