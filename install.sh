#!/usr/bin/env bash
set -e

echo "Installing MangoWC + Dynamic Island packages, fonts & themes..."
sudo pacman -S --needed --noconfirm \
    waybar fuzzel mako kitty fish swaybg \
    grim slurp wl-clipboard sway-contrib libnotify \
    ttf-jetbrains-mono-nerd inter-font noto-fonts-emoji wtype \
    wlr-randr hyprlock playerctl \
    xdg-desktop-portal xdg-desktop-portal-gtk gnome-themes-extra \
    papirus-icon-theme bibata-cursor-theme qt5ct qt6ct kvantum

echo "Linking dotfiles..."
mkdir -p ~/.config ~/.local/bin ~/Pictures/Screenshots

for dir in mango waybar fuzzel mako kitty fish hypr fontconfig gtk-3.0 gtk-4.0; do
    rm -rf ~/.config/"$dir"
    ln -s "$HOME/dotfiles/.config/$dir" ~/.config/"$dir"
done

# Link all custom scripts (screenshot, wallpaper-picker, emoji-picker)
for script in screenshot wallpaper-picker emoji-picker; do
    if [ -f "$HOME/dotfiles/.local/bin/$script" ]; then
        ln -sf "$HOME/dotfiles/.local/bin/$script" ~/.local/bin/"$script"
        chmod +x ~/.local/bin/"$script"
    fi
done

# Update paths in MangoWC & hyprlock to match current $HOME
sed -i "s|/home/[^/]*/dotfiles|$HOME/dotfiles|g; s|/home/[^/]*/.local|$HOME/.local|g; s|/home/[^/]*/Pictures|$HOME/Pictures|g" \
    "$HOME/dotfiles/.config/mango/config.conf" \
    "$HOME/dotfiles/.config/hypr/hyprlock.conf"

# Set system-wide dark theme, Inter font, Bibata cursor & Asia/Dhaka locale/timezone
gsettings set org.gnome.desktop.interface color-scheme "prefer-dark" || true
gsettings set org.gnome.desktop.interface gtk-theme "Adwaita-dark" || true
gsettings set org.gnome.desktop.interface icon-theme "Papirus-Dark" || true
gsettings set org.gnome.desktop.interface font-name "Inter Semi-Bold 10" || true
gsettings set org.gnome.desktop.interface cursor-theme "Bibata-Modern-Classic" || true
gsettings set org.gnome.desktop.interface cursor-size 24 || true

fc-cache -fv
sudo chsh -s /usr/bin/fish "$USER" || chsh -s /usr/bin/fish

echo "Done! Reload MangoWC (SUPER + R) or log back in."

