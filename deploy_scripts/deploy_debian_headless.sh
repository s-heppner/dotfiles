#!/bin/bash

echo "Deploying for headless machine"

# Allow ./symlink_dotfile.sh to be executed
chmod +x ./symlink_dotfile.sh

DOTFILE_DIR=$(dirname "$(pwd)")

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
# `base16/` and its subdirectories are real directories. Other repos add
# palettes to `themes/` and hooks to `hooks.d/` (see COLORS.md). This repo ships
# no palettes: without any, the built-in `terminal` palette is used.
# Older deploys linked the whole `base16` directory, and later `themes` to this
# repo. Remove those symlinks first, otherwise the directories would be created
# inside this repo.
if [ -L "${HOME}/.config/s-heppner/base16" ]; then
    rm "${HOME}/.config/s-heppner/base16"
fi
if [ -L "${HOME}/.config/s-heppner/base16/themes" ]; then
    rm "${HOME}/.config/s-heppner/base16/themes"
fi
mkdir -p ${HOME}/.config/s-heppner/base16/hooks.d ${HOME}/.config/s-heppner/base16/themes
# emoji table for `emoji-to-clipboard`
./symlink_dotfile.sh ${DOTFILE_DIR}/home/.config/s-heppner/emoji ${HOME}/.config/s-heppner/emoji
# Make my own scripts executable
# Note that the `~/.mybin` is in the `$PATH`!
./symlink_dotfile.sh ${DOTFILE_DIR}/mybin ${HOME}/.mybin
