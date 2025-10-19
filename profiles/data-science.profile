# Data Science FireJail profile for OpenCode
# For Python, R, Jupyter notebooks, and data processing
# Allows data science tools, network for package installation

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

noblacklist ${HOME}/.python-history
noblacklist ${HOME}/.python_history
noblacklist ${HOME}/.pythonhist
noblacklist ${HOME}/.pylint.d
noblacklist ${HOME}/.ipython
noblacklist ${HOME}/.jupyter
noblacklist ${HOME}/.matplotlib
noblacklist ${HOME}/.conda
noblacklist ${HOME}/.local/lib/python*

noblacklist ${HOME}/.Rhistory
noblacklist ${HOME}/.Rprofile
noblacklist ${HOME}/.RData
noblacklist ${HOME}/.local/lib/R

noblacklist ${HOME}/.config/git
noblacklist ${HOME}/.gitconfig

noblacklist ${HOME}/.local/bin
noblacklist ${HOME}/.local/share

whitelist ~/.opencode
whitelist ~/.local/share/opencode
whitelist ~/.cache
whitelist ~/.config
whitelist ~/.gitconfig
whitelist ~/Downloads
whitelist ~/data
whitelist ~/datasets

read-only ~/.opencode
read-only ~/.local/share/opencode
