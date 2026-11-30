# My alias definitions

# (2023-08-29, s-heppner)
# thefuck alias
if [ -f /usr/bin/thefuck ]; then
    eval "$(thefuck --alias)"
fi

# (2024-04-20, s-heppner)
# eza aliases (better ls)
if [ -f /usr/bin/eza ]; then
    alias ls="eza"
    alias lt='eza --tree --level=2'
fi

# (2024-04-20, s-heppner)
# bat alias (better cat)
if [ -f /usr/bin/bat ]; then
    alias cat="bat"
fi

# (2024-10-24, s-heppner)
# alias for easier navigation
alias ..="cd .."
alias ...="cd ../.."

# (2026-11-30, s-heppner)
# aliases for tar, because I never remember the flags
# Usage: targz archive.tar.gz dir/ file...
#        untar archive.tar.gz
alias targz='tar -czvf'
alias untar='tar -xvf'

# (2024-11-14, s-heppner)
# alias for neovim, if it is installed
if [ -f /usr/local/bin/nvim ]; then
    alias vim="nvim"
fi

# (2024-12-18, s-heppner)
# alias for git-link-to-markdown
if [ -f ~/.mybin/git-link-to-markdown ]; then
    alias md="git-link-to-markdown"
fi

# (2026-06-26, s-heppner)
# alias for umlaut-to-clipboard
if [ -f ~/.mybin/umlaut-to-clipboard ]; then
    alias u="umlaut-to-clipboard"
fi

# (2026-08-10, s-heppner)
# alias for emoji-to-clipboard
if [ -f ~/.mybin/emoji-to-clipboard ]; then
    alias e="emoji-to-clipboard"
fi

# (2024-12-29, s-heppner)
# alias for python-filetags
FILETAG_PATH="$HOME/workspace/git.s-heppner.com/python-filetags"
if [ -f "${FILETAG_PATH}/venv/bin/python3" ]; then
    alias tag="${FILETAG_PATH}/venv/bin/python3 ${FILETAG_PATH}/filetags/main.py"
fi

# (2025-01-24, s-heppner)
# Alias for kanata (keyboard remapping tool)
KANATA_PATH="$HOME/workspace/github.com/jtroo/kanata/target/release/kanata"
if [ -f "${KANATA_PATH}" ]; then
    alias kanata_as_sudo="sudo ${KANATA_PATH} --cfg ${HOME}/.kanata.kbd"
fi

# (2025-07-19, s-heppner)
# Set numpad comma to dot in this session (resets automatically with reboot)
# Only tested on Cinnamon (Wayland)
alias numpad_comma_to_dot="setxkbmap -option kpdl:dot"

# alias for git-open
if [ -f ~/.mybin/open-repo-in-browser ]; then
    alias gito='open-repo-in-browser'
fi

# (2026-10-31, s-heppner)
# alias for git-merged
if [ -f ~/.mybin/git-merged ]; then
    alias gitm='git-merged'
fi

# alias for base16-color-scheme
alias color-scheme='base16-color-scheme'
