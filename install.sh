#!/usr/bin/env bash
set -e

echo "Installing MangoWC + Dynamic Island packages, fonts & themes..."
sudo pacman -S --needed --noconfirm \
    waybar fuzzel mako kitty fish swaybg \
    grim slurp wl-clipboard sway-contrib libnotify \
    ttf-jetbrains-mono-nerd inter-font wlr-randr hyprlock playerctl \
    xdg-desktop-portal xdg-desktop-portal-gtk gnome-themes-extra \
    papirus-icon-theme bibata-cursor-theme qt5ct qt6ct kvantum

echo "Linking dotfiles..."
mkdir -p ~/.config ~/.local/bin ~/Pictures/Screenshots

for dir in mango waybar fuzzel mako kitty fish hypr fontconfig gtk-3.0 gtk-4.0; do
    rm -rf ~/.config/"$dir"
    ln -s "$HOME/dotfiles/.config/$dir" ~/.config/"$dir"
done

if [ -f "$HOME/dotfiles/.local/bin/screenshot" ]; then
    ln -sf "$HOME/dotfiles/.local/bin/screenshot" ~/.local/bin/screenshot
    chmod +x ~/.local/bin/screenshot
fi

if [ -f "$HOME/dotfiles/.local/bin/wallpaper-picker" ]; then
    ln -sf "$HOME/dotfiles/.local/bin/wallpaper-picker" ~/.local/bin/wallpaper-picker
    chmod +x ~/.local/bin/wallpaper-picker
fi

# System-wide dark theme, Inter font & Bibata cursor
gsettings set org.gnome.desktop.interface color-scheme "prefer-dark" || true
gsettings set org.gnome.desktop.interface gtk-theme "Adwaita-dark" || true
gsettings set org.gnome.desktop.interface icon-theme "Papirus-Dark" || true
gsettings set org.gnome.desktop.interface font-name "Inter Semi-Bold 10" || true
gsettings set org.gnome.desktop.interface cursor-theme "Bibata-Modern-Classic" || true
gsettings set org.gnome.desktop.interface cursor-size 24 || true

fc-cache -fv
chsh -s /usr/bin/fish

echo "Done! Reload MangoWC (SUPER + R) or log back in."

