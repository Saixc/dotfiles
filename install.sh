#!/usr/bin/env bash
set -e

echo "Installing required packages..."
sudo pacman -S --needed --noconfirm \
    waybar fuzzel mako kitty fish swaybg \
    grim slurp wl-clipboard sway-contrib libnotify \
    ttf-jetbrains-mono-nerd wlr-randr hyprlock playerctl \
    xdg-desktop-portal xdg-desktop-portal-gtk gnome-themes-extra

echo "Linking dotfiles..."
mkdir -p ~/.config ~/.local/bin ~/Pictures/Screenshots

for dir in mango waybar fuzzel mako kitty fish hypr; do
    rm -rf ~/.config/"$dir"
    ln -s "$HOME/dotfiles/.config/$dir" ~/.config/"$dir"
done

if [ -f "$HOME/dotfiles/.local/bin/screenshot" ]; then
    ln -sf "$HOME/dotfiles/.local/bin/screenshot" ~/.local/bin/screenshot
    chmod +x ~/.local/bin/screenshot
fi

gsettings set org.gnome.desktop.interface color-scheme "prefer-dark" || true
gsettings set org.gnome.desktop.interface gtk-theme "Adwaita-dark" || true
chsh -s /usr/bin/fish

echo "Done! Press SUPER + R to reload MangoWC or log back in."

