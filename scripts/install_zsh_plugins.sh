#!/usr/bin/env bash
set -euo pipefail

PLUGIN_DIR="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins"
mkdir -p "$PLUGIN_DIR"

# "name url" pairs (plain array, so this also runs on macOS's bash 3.2)
plugins_to_install=(
  "zsh-syntax-highlighting https://github.com/zsh-users/zsh-syntax-highlighting.git"
  "zsh-history-substring-search https://github.com/zsh-users/zsh-history-substring-search.git"
  "zsh-autopair https://github.com/hlissner/zsh-autopair.git"
  "zsh-autosuggestions https://github.com/zsh-users/zsh-autosuggestions.git"
)

for entry in "${plugins_to_install[@]}"; do
  read -r plugin url <<< "$entry"
  if [ ! -d "$PLUGIN_DIR/$plugin" ]; then
    echo "[*] Installing missing Zsh plugin: $plugin"
    git clone "$url" "$PLUGIN_DIR/$plugin"
  else
    echo "[✓] Plugin already installed: $plugin"
  fi
done

# Powerlevel10k is a theme, so it lives in themes/ rather than plugins/
THEME_DIR="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes"
mkdir -p "$THEME_DIR"
if [ ! -d "$THEME_DIR/powerlevel10k" ]; then
  echo "[*] Installing missing Zsh theme: powerlevel10k"
  git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$THEME_DIR/powerlevel10k"
else
  echo "[✓] Theme already installed: powerlevel10k"
fi

echo "[✓] All plugins installed."
