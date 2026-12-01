# MangoWC Monochrome Dotfiles

Minimalist, frosted-obsidian Wayland rice for **Arch Linux** built around **MangoWC**, **Waybar**, **Fuzzel**, **Mako**, and **Kitty**.

![Desktop Preview](screenshot.png)

## Quick Install (Arch Linux)

```bash
git clone https://github.com ~/dotfiles
cd ~/dotfiles
./install.sh
```

## Stack

- **Compositor:** MangoWC (Wayland)
- **Status Bar:** Waybar (3-island monochrome obsidian layout with Dynamic Island media/clock)
- **Launcher & Clipboard:** Fuzzel + `cliphist` + `wtype` (auto-paste)
- **Notifications:** Mako
- **Terminal & Shell:** Kitty + Fish + Fastfetch
- **Wallpaper & Lock:** `swaybg` + `hyprlock`
- **Theme & Icons:** Adwaita-dark / Fusion Dark, Papirus-Dark, Bibata-Modern-Classic, JetBrainsMono Nerd Font

## Keybindings

| Shortcut | Action |
| :--- | :--- |
| `SUPER + Space` | Open App Launcher (`fuzzel`) |
| `SUPER + Q` | Open Terminal (`kitty`) |
| `SUPER + C` | Close Active Window |
| `SUPER + SHIFT + V` | Clipboard History with Auto-Paste (`cliphist`) |
| `SUPER + SHIFT + S` | Area Screenshot (saves to `~/Pictures/Screenshots` + copies) |
| `Print` | Full-Screen Screenshot |
| `SUPER + W` | Wallpaper Switcher (`fuzzel` + `swaybg`) |
| `SUPER + 1..9` | Switch Workspace (1–9) |
| `ALT + 1..9` | Move Window to Workspace (1–9) |
| `SUPER + R` | Reload MangoWC Config |
| `SUPER + M` | Exit MangoWC |

