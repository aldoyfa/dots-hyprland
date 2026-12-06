<div align="center">

# aldoyfa's Hyprland desktop

My personal desktop config for **CachyOS + Hyprland**, built on top of
[end-4's illogical-impulse](https://github.com/end-4/dots-hyprland) and the
[end4-pC](https://github.com/pctrade/end4-pC) shell fork.

</div>

<p align="center">
  <img src="assets/desktop.webp" alt="My desktop: Mary wallpaper with the Suisei V2 widget layout" width="100%">
</p>

The layout and widgets are the **Suisei V2** preset from the online preset gallery
([blapples.github.io](https://blapples.github.io)), which you can browse and install from the shell's
Presets page. I only changed the wallpapers. The orange accent color is set in the shell config
(`appearance.palette.accentColor`), not picked from the wallpaper.

> This is a **personal config**, tuned to my own laptop and habits. It is shared as a reference, not as a
> supported product. Expect hardcoded paths, my own presets, and choices that may not suit you.

## What this is

- **Hyprland** (Lua config, 0.55 or newer) with a **Quickshell** desktop shell: bar, sidebars, launcher,
  overview, lock screen, settings app and widgets.
- The shell I run is **`end4-pC`**, a fork of `ii` by [@pctrade](https://github.com/pctrade). The original `ii`
  shell is still in the repo as `dots/.config/quickshell/ii`. Which one loads is set by `qsConfig` in
  `dots/.config/hypr/hyprland/variables.lua`.
- Colors are generated from the wallpaper (Material You, via `matugen`), unless an accent color is set in the
  shell config.
- This repo is a fork of `end-4/dots-hyprland`. The installer, the multi-distro scaffolding under `sdata/`,
  and most of `dots/` come from upstream. See [Credits](#credits).

## What I added or changed

| Area | What it does | Where |
|---|---|---|
| **Display modes** | `Super+P` opens a menu: duplicate, extend left or right, laptop only, external only. The choice is saved and survives reboots. | `hypr/custom/scripts/display-mode.sh`, `monitor-menu.sh`, `hypr/monitors.lua` |
| **One password prompt** | Auto-login into Hyprland, then the shell's lock screen asks for the password once and also unlocks the keyring. | `illogical-impulse/config.json` (`lock.*`) and [SDDM autologin](#one-password-prompt-sddm-autologin) |
| **Keyring fix** | The shell no longer asks the keyring for data at startup, which used to trigger an early unlock prompt. | `quickshell/*/services/GoogleCloud.qml` |
| **Terminal opens tiled** | kitty asks to start maximized. A window rule ignores that so it tiles normally. | `hypr/custom/rules.lua` |
| **Preset** | A saved full-desktop preset, `mary` (colors, wallpaper, lock screen, avatar, banner), on top of the Suisei V2 look. | `illogical-impulse/presets/mary.json` |
| **Trimmed repo** | Configs for apps I no longer use (foot, Kvantum, mpv, Konsole and others) were removed, and the installer no longer references them. The default terminal is kitty. | `sdata/subcmd-install/` |

I recommend using other presets from the online gallery or creating your own. But if you want to try mine:
its images are **not** in this repo, and its paths point at my own folders. Before applying it, change the paths in `illogical-impulse/presets/mary.json` to your own images, or put your
images in one general folder (for example `~/Pictures/Wallpapers`) and point the preset there.

## Dependencies

This is an **Arch / CachyOS** setup. Below is what I actually run.

**Core, installed by `./setup install` from upstream's `illogical-impulse-*` packages**

- Hyprland, `hypridle`, `hyprlock`, `hyprsunset`, `hyprpicker`
- Quickshell (`illogical-impulse-quickshell-git`) and its Qt 6 stack
- `matugen`, `kde-material-you-colors` (in the Python environment the installer creates), `fuzzel`,
  `wlogout`, `cliphist`
- PipeWire audio, screen capture tools, fonts and themes
- KDE pieces that the dotfiles depend on: `plasma-workspace` and `kwin` (needed by `xdg-desktop-portal-kde`),
  `plasma-nm`, `bluedevil`, `polkit-kde-agent`, Dolphin, System Settings. They are libraries and helpers here;
  the Plasma desktop itself is not used.

See [`sdata/deps-info.md`](../sdata/deps-info.md) for the full upstream list.

**My additions**

| Package | Used for |
|---|---|
| `kitty`, `fish`, `starship` | terminal, shell, prompt |
| `sddm` | login manager (auto-login) |
| `gnome-keyring` | keyring, unlocked from the shell lock screen |
| `limine`, `snapper` | bootloader and Btrfs snapshots |
| `firefox`, `brave-bin`, `kate` | browsers, editor |

## Install

> Read the scripts first, and back up your own `~/.config`.

```bash
sudo pacman -S --needed git
git clone --recursive https://github.com/aldoyfa/dots-hyprland ~/dots-hyprland
cd ~/dots-hyprland
./setup install
```

Then log out, pick the **Hyprland** session, and log in.

Afterwards:

1. Put your wallpapers in a folder such as `~/Pictures/Wallpapers/` and pick one in the shell's wallpaper picker, or fix the preset paths (see above).
2. If your monitors differ, edit `INTERNAL_MODE` and `EXTERNAL_MODE` in `hypr/custom/scripts/display-mode.sh`.
3. Adjust the remaining options (bar, widgets and so on) in the shell's Settings app.

### One password prompt (SDDM autologin)

This part lives in `/etc`, so the repo does not install it. Create `/etc/sddm.conf.d/autologin.conf`:

```ini
[Autologin]
User=YOUR_USERNAME
Session=hyprland
```

Enable SDDM with `sudo systemctl enable --force sddm.service`. In the shell config, keep
`lock.launchOnStartup` and `lock.security.unlockKeyring` set to `true`.

Trade-off: nobody types a password at the login screen, so the session starts behind the shell's lock
screen. If you want a normal login, skip this section.

## Usage

| Keys | Action |
|---|---|
| `Super` (tap) | Launcher and search. Type `<` to list keybinds. |
| `Super + Enter` | Terminal (kitty) |
| `Super + Escape` | Shell settings |
| `Super + P` | Display mode menu |
| `Super + D` | Toggle maximize |
| `Ctrl + Super + R` | Restart the shell |
| `Ctrl + Super + Alt + /` | Edit my custom keybinds |

My changes go in `dots/.config/hypr/custom/` (keybinds, rules, startup commands), so the upstream files stay
untouched.

## Repo layout

| Path | Contents |
|---|---|
| `dots/.config/hypr/` | Hyprland Lua config. My changes are in `custom/`. |
| `dots/.config/quickshell/end4-pC/` | The shell I run |
| `dots/.config/quickshell/ii/` | Upstream shell, kept as a fallback |
| `dots/.config/illogical-impulse/` | Shell settings and my presets |
| `dots/.config/` (kitty, fish, fuzzel, matugen, wlogout, and others) | Other app configs |
| `sdata/`, `setup` | Upstream installer and multi-distro scripts |
| `dots-extra/` | Upstream optional extras, which I don't use |

## Credits

- [**end-4**](https://github.com/end-4/dots-hyprland) for illogical-impulse, the base of everything here,
  and [@clsty](https://github.com/clsty) for the install script
- [**pctrade**](https://github.com/pctrade/end4-pC) for the `end4-pC` shell fork
- The author of the **Suisei V2** preset from the [online preset gallery](https://blapples.github.io)
- [**outfoxxed**](https://github.com/outfoxxed/) for Quickshell, and the [Hyprland](https://hypr.land) project

## License

[GPL-3.0](../LICENSE), same as upstream.
