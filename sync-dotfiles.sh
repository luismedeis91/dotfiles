#!/usr/bin/env bash

set -e

REPO="$HOME/dotfiles-linux"

mkdir -p "$REPO/home/.config"
mkdir -p "$REPO/home/.local/bin"
mkdir -p "$REPO/home/.local/share"
mkdir -p "$REPO/packages"

copy_dir() {
  if [ -d "$1" ]; then
    rsync -a "$1" "$2"
    echo "Copiado: $1"
  fi
}

copy_file() {
  if [ -f "$1" ]; then
    rsync -a "$1" "$2"
    echo "Copiado: $1"
  fi
}

copy_dir "$HOME/.config/hypr" "$REPO/home/.config/"
copy_dir "$HOME/.config/waybar" "$REPO/home/.config/"
copy_dir "$HOME/.config/rofi" "$REPO/home/.config/"
copy_dir "$HOME/.config/kitty" "$REPO/home/.config/"
copy_dir "$HOME/.config/swaync" "$REPO/home/.config/"
copy_dir "$HOME/.config/wlogout" "$REPO/home/.config/"
copy_dir "$HOME/.config/wallust" "$REPO/home/.config/"
copy_dir "$HOME/.config/fastfetch" "$REPO/home/.config/"
copy_dir "$HOME/.config/btop" "$REPO/home/.config/"
copy_dir "$HOME/.config/nvim" "$REPO/home/.config/"
copy_dir "$HOME/.config/gtk-3.0" "$REPO/home/.config/"
copy_dir "$HOME/.config/gtk-4.0" "$REPO/home/.config/"
copy_dir "$HOME/.config/Kvantum" "$REPO/home/.config/"

copy_file "$HOME/.config/starship.toml" "$REPO/home/.config/"
copy_file "$HOME/.zshrc" "$REPO/home/"
copy_file "$HOME/.bashrc" "$REPO/home/"
copy_file "$HOME/.gitconfig" "$REPO/home/"
copy_file "$HOME/.p10k.zsh" "$REPO/home/"

copy_dir "$HOME/.local/bin/" "$REPO/home/.local/bin/"

dnf repoquery --userinstalled >"$REPO/packages/dnf-userinstalled.txt" 2>/dev/null || true
dnf list installed >"$REPO/packages/dnf-installed-full.txt" 2>/dev/null || true
flatpak list --app --columns=application >"$REPO/packages/flatpak-apps.txt" 2>/dev/null || true
cat /etc/os-release >"$REPO/packages/os-release.txt" 2>/dev/null || true

echo "Dotfiles sincronizados."
