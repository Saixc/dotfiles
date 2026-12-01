# MangoWC Dotfiles

Minimal, **Dynamic Island (iOS + Nothing OS inspired)** Wayland setup for **MangoWC** on Arch / CachyOS.

![Desktop Preview](showcase.png)

## Components

| Role | Tool |
| :--- | :--- |
| **Window Manager** | MangoWC (`120Hz` + Catppuccin Mocha borders) |
| **Status Bar** | Waybar (Floating 3-island layout, live `mpris` media pill, RAM, WirePlumber, power menu) |
| **Notifications** | Mako (Top-center Dynamic Island drop-down banners) |
| **Lock Screen** | `hyprlock` (Blurred wallpaper + matching obsidian pill clock) |
| **App Launcher** | Fuzzel |
| **Terminal & Shell** | Kitty + Fish (`folder >` minimal prompt) |
| **Wallpaper** | `swaybg` |
| **Screenshots** | `grimshot` (`grim` + `slurp` + `wl-clipboard`) |

## Keybindings

| Shortcut | Action |
| :--- | :--- |
| `SUPER + Space` | Open Fuzzel app launcher |
| `SUPER + Q` | Open Kitty terminal |
| `SUPER + C` | Close active window |
| `SUPER + V` | Toggle floating / tiling |
| `SUPER + L` | Lock screen (`hyprlock`) |
| `SUPER + R` | Reload MangoWC config |
| `SUPER + M` | Exit MangoWC |
| `SUPER + Shift + S` | Screenshot selected area (save + copy) |
| `Print` | Screenshot full screen (save + copy) |
| `SUPER + 1..9` | Switch workspace |
| `ALT + 1..9` | Move window to workspace |
| `SUPER + N` | Switch window layout (`Tile`, `Scroller`, etc.) |
| `ALT + F` | Toggle fullscreen |
| `XF86Audio*` | Hardware volume & media play/pause/next/prev |

## Quick Install (Fresh Arch / CachyOS)

```bash
git clone https://github.com/Saixc/dotfiles.git ~/dotfiles
cd ~/dotfiles && ./install.sh
```

