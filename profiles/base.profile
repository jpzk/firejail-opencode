# Base FireJail profile for OpenCode
# This provides minimal security hardening while allowing basic operations
# Use this as a starting point for custom profiles

include /etc/firejail/disable-common.inc

caps.drop all
nonewprivs
nodvd
nosound
notv
novideo
noinput
seccomp

whitelist ~/.opencode
whitelist ~/.local/share/opencode
whitelist ~/.cache
whitelist ~/.config

read-only ~/.opencode
read-only ~/.local/share/opencode
