#!/bin/bash

echo "Deploying for headless machine"

# Allow ./symlink_dotfile.sh to be executed
chmod +x ./symlink_dotfile.sh

DOTFILE_DIR=$(dirname "$(pwd)")

# NeoVIM
./symlink_dotfile.sh ${DOTFILE_DIR}/home/.config/nvim ${HOME}/.config/nvim
# tmux
./symlink_dotfile.sh ${DOTFILE_DIR}/home/.tmux.conf ${HOME}/.tmux.conf
# git
./symlink_dotfile.sh ${DOTFILE_DIR}/home/.gitconfig ${HOME}/.gitconfig
# Bash
./symlink_dotfile.sh ${DOTFILE_DIR}/home/.bashrc ${HOME}/.bashrc
./symlink_dotfile.sh ${DOTFILE_DIR}/home/.bashrc_scripts ${HOME}/.bashrc_scripts
# Graphical session environment (only read by `/etc/X11/Xsession`, harmless headless)
./symlink_dotfile.sh ${DOTFILE_DIR}/home/.xsessionrc ${HOME}/.xsessionrc
# Configs of my own scripts live in `~/.config/s-heppner/<script>/`. The
# directory itself is not a symlink, so it can also hold private, untracked
# configs (e.g. for `tunnel`, `set_git_config`, `nas`).
mkdir -p ${HOME}/.config/s-heppner
# base16 color palettes (shared by bash and tmux; switch with `base16-color-scheme`).
# `base16/` is a real directory: `themes/` links to this repo, and `hooks.d/`
# holds hooks that other configs add (see COLORS.md).
# Older deploys linked the whole `base16` directory. Remove that symlink first,
# otherwise `themes` and `hooks.d` would be created inside this repo.
if [ -L "${HOME}/.config/s-heppner/base16" ]; then
    rm "${HOME}/.config/s-heppner/base16"
fi
mkdir -p ${HOME}/.config/s-heppner/base16/hooks.d
./symlink_dotfile.sh ${DOTFILE_DIR}/home/.config/s-heppner/base16/themes ${HOME}/.config/s-heppner/base16/themes
# emoji table for `emoji-to-clipboard`
./symlink_dotfile.sh ${DOTFILE_DIR}/home/.config/s-heppner/emoji ${HOME}/.config/s-heppner/emoji
# Make my own scripts executable
# Note that the `~/.mybin` is in the `$PATH`!
./symlink_dotfile.sh ${DOTFILE_DIR}/mybin ${HOME}/.mybin
