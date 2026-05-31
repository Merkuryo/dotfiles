#!/usr/bin/env bash
# install.sh — Idempotent dotfiles installer
# Creates symlinks from $HOME to files in this repo
# Safe to run multiple times

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles_backup/$(date +%Y%m%d_%H%M%S)"

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

log()    { echo -e "${GREEN}[+]${NC} $*"; }
warn()   { echo -e "${YELLOW}[!]${NC} $*"; }
error()  { echo -e "${RED}[x]${NC} $*"; }

backup_and_link() {
  local src="$1"
  local dest="$2"

  if [ -e "$dest" ] && [ ! -L "$dest" ]; then
    mkdir -p "$BACKUP_DIR"
    warn "Backing up existing $dest → $BACKUP_DIR/"
    mv "$dest" "$BACKUP_DIR/"
  fi

  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
    log "Already linked: $dest"
    return
  fi

  ln -sf "$src" "$dest"
  log "Linked: $dest → $src"
}

install_zsh() {
  log "Installing zsh config..."
  backup_and_link "$DOTFILES_DIR/zsh/.zshrc" "$HOME/.zshrc"
  backup_and_link "$DOTFILES_DIR/zsh/aliases.zsh" "$HOME/.aliases.zsh"

  if [ ! -f "$HOME/.local.zsh" ]; then
    cp "$DOTFILES_DIR/zsh/local.zsh.example" "$HOME/.local.zsh"
    log "Created ~/.local.zsh from example (machine-specific config)"
  fi
}

install_tmux() {
  log "Installing tmux config..."
  backup_and_link "$DOTFILES_DIR/tmux/.tmux.conf" "$HOME/.tmux.conf"

  # Install tmux plugin manager if not present
  if [ ! -d "$HOME/.tmux/plugins/tpm" ]; then
    log "Installing tmux plugin manager (tpm)..."
    git clone --quiet https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
  fi
}

install_git() {
  log "Installing git config..."
  backup_and_link "$DOTFILES_DIR/git/.gitconfig" "$HOME/.gitconfig"
  backup_and_link "$DOTFILES_DIR/git/.gitignore_global" "$HOME/.gitignore_global"
}

install_nvim() {
  if command -v nvim &>/dev/null; then
    log "Installing neovim config..."
    mkdir -p "$HOME/.config/nvim"
    backup_and_link "$DOTFILES_DIR/nvim/init.vim" "$HOME/.config/nvim/init.vim"
  else
    warn "neovim not found, skipping nvim config"
  fi
}

check_dependencies() {
  local missing=()
  command -v git  &>/dev/null || missing+=("git")
  command -v zsh  &>/dev/null || missing+=("zsh")
  command -v tmux &>/dev/null || missing+=("tmux")

  if [ ${#missing[@]} -gt 0 ]; then
    warn "Missing optional dependencies: ${missing[*]}"
    warn "Install with: sudo apt install ${missing[*]}"
  fi
}

main() {
  log "Starting dotfiles installation from $DOTFILES_DIR"
  check_dependencies
  install_zsh
  install_tmux
  install_git
  install_nvim
  log "Done! Restart your shell or run: source ~/.zshrc"
}

main "$@"
