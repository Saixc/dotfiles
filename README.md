# MangoWC Dotfiles

Minimal, translucent **Catppuccin Mocha** Wayland setup for **MangoWC** on Arch / CachyOS.

![Desktop Preview](preview.png)

## Components

| Role | Tool |
| :--- | :--- |
| **Window Manager** | MangoWC (`120Hz` + Catppuccin Mocha borders) |
| **Status Bar** | Waybar (Mango workspaces, layout, taskbar, WirePlumber, centered clock) |
| **App Launcher** | Fuzzel |
| **Notifications** | Mako |
| **Terminal & Shell** | Kitty + Fish (`folder >` minimal prompt) |
| **Wallpaper** | `swaybg` |
| **Screenshots** | `grimshot` (`grim` + `slurp` + `wl-clipboard`) |

## Keybindings

| Shortcut | Action |
| :--- | :--- |
| `SUPER + Space` | Open Fuzzel app launcher |
| `SUPER + Q` | Open Kitty terminal |
| `SUPER + C` | Close active window |
| `SUPER + R` | Reload MangoWC config |
| `SUPER + M` | Exit MangoWC |
| `SUPER + Shift + S` | Screenshot selected area (save + copy) |
| `Print` | Screenshot full screen (save + copy) |
| `SUPER + 1..9` | Switch workspace |
| `ALT + 1..9` | Move window to workspace |
| `SUPER + N` | Switch window layout (`Tile`, `Scroller`, etc.) |
| `ALT + F` | Toggle fullscreen |
| `ALT + Backslash` | Toggle floating |

## Quick Install (Fresh Arch / CachyOS)

```bash
git clone https://github.com ~/dotfiles
cd ~/dotfiles && ./install.sh
```

