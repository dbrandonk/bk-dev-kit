#!/bin/bash

# Fail out if a step fails.
set -euo pipefail

sudo apt update
sudo DEBIAN_FRONTEND=noninteractive apt install -y --fix-missing \
  aspell \
  bash-completion \
  checkinstall \
  clang-tidy \
  curl \
  fd-find \
  feh \
  fish \
  git \
  htop \
  imagemagick \
  luarocks \
  man \
  pipx \
  python3-venv \
  ranger \
  silversearcher-ag \
  stow \
  sudo \
  tig \
  tmux \
  trash-cli \
  tree \
  universal-ctags \
  vim \
  vim-gtk3 \
  wget \
  x11-xserver-utils \
  xclip \
  yamllint

pipx install --force ast-grep-cli
pipx install --force pynvim

# uv (only if missing) and some tooling.
export PATH="$HOME/.local/bin:$PATH"
command -v uv || curl -LsSf https://astral.sh/uv/install.sh | sh -s -- --no-modify-path
uv tool install --force magic-wormhole
uv tool install --force sqlite-web

# Python 3.11
uv python install 3.11

# Install AWS CLI v2
curl -fsSL https://awscli.amazonaws.com/v2/install.sh | bash
aws --version

# Install ripgrep
curl -fLo /tmp/ripgrep_16.0.0_amd64.deb https://github.com/BurntSushi/ripgrep/releases/download/16.0.0/ripgrep_16.0.0-1_amd64.deb
sudo apt install -y /tmp/ripgrep_16.0.0_amd64.deb
rm /tmp/ripgrep_16.0.0_amd64.deb
rg --pcre2-version # need PCRE2 for nvim's rip-substitute.

# Install fzf.
~/.fzf/uninstall || true
rm -rf ~/.fzf
git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf
~/.fzf/install --all --no-update-rc

# Install lazygit.
sudo rm -rf /usr/local/bin/lazygit
curl -Lo /tmp/lazygit_0.57.0_Linux_x86_64.tar.gz https://github.com/jesseduffield/lazygit/releases/download/v0.57.0/lazygit_0.57.0_Linux_x86_64.tar.gz
tar -C /tmp -xf /tmp/lazygit_0.57.0_Linux_x86_64.tar.gz lazygit
sudo install /tmp/lazygit /usr/local/bin/lazygit
rm /tmp/lazygit_0.57.0_Linux_x86_64.tar.gz /tmp/lazygit

# Remove any stale nvim artifacts.
rm -rf ~/.config/nvim
rm -rf ~/.local/share/nvim
rm -rf ~/.local/state/nvim
rm -rf ~/.cache/nvim

# Link configs
CONFIGS_DIR="$(dirname "$(realpath "$0")")/configs"
mkdir -p ~/.config ~/.claude/skills
if ! stow --restow --dir="$CONFIGS_DIR" --target="$HOME" bash-extra tmux vim nvim claude; then
  echo "ERROR: stow could not link the configs. A real file (not a stow link) already existed."
  exit 1
fi

# Install nvim+LazyVim
curl -Lo /tmp/nvim-linux-x86_64.tar.gz https://github.com/neovim/neovim/releases/download/v0.12.1/nvim-linux-x86_64.tar.gz
sudo rm -rf /opt/nvim-linux-x86_64
sudo tar -C /opt -xzf /tmp/nvim-linux-x86_64.tar.gz
rm /tmp/nvim-linux-x86_64.tar.gz
