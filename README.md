# OmaLegacy — Shreyas's Omarchy Dotfiles

200+ days of Omarchy customization, backed up and version-controlled.

## Restore on a fresh Omarchy install

```bash
sudo pacman -S yadm && yadm clone https://github.com/shreyasmene06/OmaLegacy.git && yadm checkout -f && yadm config status.showUntrackedFiles no
```

After restore, apply your theme and regenerate backgrounds:
```bash
omarchy theme set catppuccin
omarchy theme bg next   # cycle to your preferred wallpaper
```

## What's backed up

| Category | Contents |
|----------|----------|
| **Window Manager** | Hyprland — bindings, monitors, input, looknfeel, animations, idle, lock screen, env vars, autostart, 100+ screen shaders |
| **Status Bar** | Waybar — current config/style + 50+ experimental theme drafts |
| **Terminal** | Foot terminal config (JetBrainsMono Nerd Font, catppuccin theme colors) |
| **Launcher** | Walker config with custom columns and providers |
| **Notifications** | Mako config |
| **Themes** | 33 custom Omarchy themes (colors.toml, waybar.css, foot.ini, ghostty, kitty, etc.) |
| **Shell** | ZSH with Powerlevel10k, Oh My Zsh, fzf, zoxide, starship |
| **Aliases** | `game`, `college`, `mint`, `tailoff`, `pbcopy`, `anime`, `choris`, `sound-fix`, `ff`, `c`, `t`, `n`, and more |
| **Editor** | Neovim with custom plugins (blink, copilot, jupyter, omarchy-hotreload, live-server) |
| **Prompt** | Powerlevel10k (rainbow style) + Starship |
| **Git** | Global git config with aliases, histogram diffs, rerere enabled |
| **Emoji** | `.XCompose` — quick emoji via CapsLock sequences |
| **Custom Scripts** | `choris`, `zoom-video-bg`, `wayflipper`, `motion-wallpaper-*`, `screensaver-maker` |
| **Btop** | System monitor config |
| **Fastfetch** | System info config |

## What's NOT backed up

Background images and theme preview screenshots (too large for git). Reinstall them after restore:
```bash
omarchy theme set <name>   # regenerates theme configs
omarchy theme bg next      # cycle wallpapers
omarchy theme install <url> # reinstall any theme from GitHub
```

## Updating

After making changes, sync them back:
```bash
yadm add ~/.config/hypr/ # or whatever changed
yadm commit -m "describe your change"
yadm push
```
