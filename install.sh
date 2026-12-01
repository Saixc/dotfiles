#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE}")" && pwd)"

echo "==> Installing packages from Arch repositories..."
sudo pacman -S --needed --noconfirm \
    mangowc waybar fuzzel mako swaybg hyprlock kitty fish fastfetch \
    wl-clipboard cliphist wtype grim slurp swappy \
    pipewire wireplumber pavucontrol playerctl brightnessctl \
    ttf-jetbrains-mono-nerd noto-fonts noto-fonts-emoji noto-fonts-cjk \
    papirus-icon-theme gnome-themes-extra \
    xdg-desktop-portal xdg-desktop-portal-gtk

echo "==> Backing up existing configs to ~/.config.bak..."
mkdir -p "$HOME/.config" "$HOME/.local/bin" "$HOME/Pictures/Screenshots" "$HOME/Pictures/Wallpapers"
for dir in mango waybar fuzzel mako kitty fish; do
    if [ -d "$HOME/.config/$dir" ]; then
        rm -rf "$HOME/.config.bak/$dir"
        mkdir -p "$HOME/.config.bak"
        mv "$HOME/.config/$dir" "$HOME/.config.bak/$dir"
    fi
done

echo "==> Installing configs, scripts, and wallpapers..."
cp -r "$DOTFILES_DIR/.config/"* "$HOME/.config/"
if [ -d "$DOTFILES_DIR/.local/bin" ]; then
    cp -r "$DOTFILES_DIR/.local/bin/"* "$HOME/.local/bin/"
    chmod +x "$HOME/.local/bin/"* 2>/dev/null || true
fi
if [ -d "$DOTFILES_DIR/wallpapers" ] && [ "$(ls -A "$DOTFILES_DIR/wallpapers")" ]; then
    cp -r "$DOTFILES_DIR/wallpapers/"* "$HOME/Pictures/Wallpapers/"
    FIRST_WALL=$(ls "$HOME/Pictures/Wallpapers/"* | head -n 1)
    sed -i "s|exec_once=swaybg .*|exec_once=swaybg -i $FIRST_WALL -m fill|" "$HOME/.config/mango/config.conf"
fi

# Expand $HOME in MangoWC config
sed -i "s|\$HOME|$HOME|g" "$HOME/.config/mango/config.conf"

echo "==> Applying dark mode..."
gsettings set org.gnome.desktop.interface color-scheme "prefer-dark" 2>/dev/null || true
gsettings set org.gnome.desktop.interface gtk-theme "Adwaita-dark" 2>/dev/null || true
gsettings set org.gnome.desktop.interface icon-theme "Papirus-Dark" 2>/dev/null || true

fc-cache -f

echo "==> Done! Select MangoWC in your display manager (or run mango from TTY)."

