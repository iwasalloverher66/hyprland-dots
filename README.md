# hyprland-dots

Personal dotfiles for Hyprland. The Hyprland config is written in **Lua** (the `hl.*` API) and split into modules.

## Screenshots

### Desktop

<p align="center">
  <img src="assets/screenshots/desktop.png" alt="Desktop" width="100%">
</p>

### Waybar

<p align="center">
  <img src="assets/screenshots/waybar-dark.png" alt="Waybar dark" width="100%"><br>
  <img src="assets/screenshots/waybar-light.png" alt="Waybar light" width="100%">
</p>

### SwayNC

<table>
  <tr>
    <td width="30%" align="center"><img src="assets/screenshots/swaync-dark.png" alt="SwayNC dark"><br><sub>Dark</sub></td>
    <td width="30%" align="center"><img src="assets/screenshots/swaync-light.png" alt="SwayNC light"><br><sub>Light</sub></td>
    <td width="40%" valign="middle">
      <b>Notification center</b><br><br>
      Slides in from the right edge (layer rule on <code>swaync-control-center</code>) and follows the dark/light theme.
    </td>
  </tr>
</table>

### Rofi

<table>
  <tr>
    <td width="40%" valign="middle">
      <b>Launcher &amp; clipboard</b><br><br>
      Application launcher (<code>Super + R</code>) and clipboard manager. Pressing the key again closes the menu.
    </td>
    <td width="20%" align="center"><img src="assets/screenshots/rofi-dark.png" alt="Rofi dark"><br><sub>Dark</sub></td>
    <td width="20%" align="center"><img src="assets/screenshots/rofi-light.png" alt="Rofi light"><br><sub>Light</sub></td>
    <td width="20%" align="center"><img src="assets/screenshots/rofi-clipboard.png" alt="Rofi clipboard"><br><sub>Clipboard</sub></td>
  </tr>
</table>

### Wallpaper picker

<table>
  <tr>
    <td width="30%" align="center"><img src="assets/screenshots/picker-dark.png" alt="Picker dark"><br><sub>Dark</sub></td>
    <td width="30%" align="center"><img src="assets/screenshots/picker-light.png" alt="Picker light"><br><sub>Light</sub></td>
    <td width="40%" valign="middle">
      <b>Wallpaper picker</b><br><br>
      Rofi-based picker (<code>Super + T</code>) powered by <code>auto_walls</code>.
    </td>
  </tr>
</table>

## Structure

```
.config/
├── hypr/
│   ├── hyprland.lua        # entry point, loads the modules
│   ├── hyprlock.conf       # lock screen
│   └── modules/
│       ├── monitors.lua    # monitors
│       ├── exec-once.lua   # autostart
│       ├── deco.lua        # look and feel, animations
│       ├── windowrule.lua  # window, layer and workspace rules
│       ├── input.lua       # keyboard and mouse
│       ├── env.lua         # environment variables, gestures, devices
│       └── binds.lua       # keybindings
├── waybar/  rofi/  swaync/  nwg-dock-hyprland/   # bar, launcher, notifications, dock
├── themesw/                # units for switching the light/dark theme
├── auto_walls/             # automatic wallpaper changer config
├── kitty/  fish/  htop/  fontconfig/  nwg-look/
.local/bin/                 # custom scripts
ly/                         # ly display manager config
```

## Load order

`hyprland.lua` adds `~/.config/hypr/?.lua` to `package.path` and loads the modules in this order:
`monitors` → `exec-once` → `deco` → `windowrule` → `input` → `env` → `binds`.
At the end, `render:cm_auto_hdr 0` and `render:direct_scanout 0` are set through `hyprctl keyword`.

## Modules

### Monitors (`monitors.lua`)

| Output | Mode          | Position | Notes                                       |
| ------ | ------------- | -------- | ------------------------------------------- |
| `DP-1` | 1920x1080@165 | `0x1080` | scale 1                                     |
| `DP-3` | 1920x1080@144 | `0x0`    | scale 1, transform 2 (rotated 180°), 10 bit |

### Autostart (`exec-once.lua`)

On the `hyprland.start` event the following are launched:

- `swaync` — notification center;
- `awww-daemon` — wallpaper daemon;
- `~/.config/waybar/scripts/launch.sh` — (re)starts Waybar.

### Look and feel (`deco.lua`)

- Layout: `dwindle`; `gaps_in = 5`, `gaps_out = 20`; 1 px border.
- No rounded corners, window opacity 1.0.
- Shadow (`range 4`, color `0xee1a1a1a`) and blur (`size 3`, `passes 1`).
- Curves: `easeOutQuint`, `easeInOutCubic`, `linear`, `almostLinear`, `quick`.
- Animations for windows, layers, workspaces, borders and fades built on those curves.

### Input (`input.lua`, `env.lua`)

- Layouts: `us, ru`, switched with `Super + Space` (`grp:win_space_toggle`).
- `follow_mouse = 1`, mouse sensitivity `-0.85`.
- Device `epic-mouse-v1` — sensitivity `-0.5`.
- Touchpad gesture: 3-finger horizontal swipe switches workspaces.
- Cursor: `XCURSOR_SIZE` and `HYPRCURSOR_SIZE` set to 24; `SCRIPTS=$HOME/.local/bin`.

### Window rules (`windowrule.lua`)

- **Floating by class/title:** blueman, nwg-look, nm-connection-editor, qt6ct, kvantummanager, engrampa, BleachBit, seahorse, eog, Qalculate!, Volume Control, etc.
- **Specific applications:**
  - `kitty` — opacity `0.9 0.8`, 2 px border;
  - Telegram (Media viewer), Lutris, rog-control-center, winetricks — floating, centered;
  - flameshot — floating + fullscreen;
  - Zen Browser Picture-in-Picture — small window in the top right, pinned;
  - `peaclock` — floating, pinned, near the top center;
  - Steam games (`steam_app_*`) — fullscreen.
- **Thunar:** dialogs centered, the file operation progress window in the bottom right, `stay_focused` for dialogs.
- **Tags:** `float`, `opaque`, `bordered`.
- **Layers:** `swaync-control-center` slides in from the right; animations are disabled for `awww-daemon` and `selection`.
- **Workspaces:** `special:magic` uses the `dwindle` layout.

## Keybindings (`binds.lua`)

`Super` is the main modifier.

### Applications and windows

| Keys                | Action                              |
| ------------------- | ----------------------------------- |
| `Super + Q`         | Terminal (`kitty`)                  |
| `Super + E`         | File manager (`Thunar`)             |
| `Super + B`         | Browser (`google-chrome-stable`)    |
| `Super + C`         | Close window                        |
| `Super + V`         | Toggle floating                     |
| `Super + P`         | Pseudo-tiling                       |
| `Super + J`         | Toggle split direction              |
| `Super + L`         | Lock the screen (`hyprlock`)        |
| `Super + N`         | Restart Waybar                      |
| `Super + Shift + Y` | Switch light/dark theme (`themesw`) |

### Rofi (via `toggle_rofi` — pressing the key again closes the menu)

| Keys                | Action                                      |
| ------------------- | ------------------------------------------- |
| `Super + R`         | Application launcher (`drun`)               |
| `Super + Shift + R` | Command runner (`run`)                      |
| `Super + Shift + E` | File browser                                |
| `Super + Shift + V` | Clipboard manager / icon picker (see notes) |
| `Super + Escape`    | Logout menu                                 |
| `Super + T`         | Wallpaper picker (`auto_walls.py rofi`)     |

### Screenshots (`hyprshot`, saved to `~/Pictures/Screenshots`)

| Keys                | Action          |
| ------------------- | --------------- |
| `Super + Shift + S` | Selected region |
| `Super + S`         | Pick a window   |

### Navigation

| Keys                          | Action                        |
| ----------------------------- | ----------------------------- |
| `Super + ←/→/↑/↓`             | Move focus                    |
| `Super + 1…0`                 | Switch to workspace 1–10      |
| `Super + Shift + 1…0`         | Move window to workspace 1–10 |
| `Super + mouse wheel`         | Next/previous workspace       |
| `Super + LMB` / `Super + RMB` | Move / resize window          |

### Multimedia

- Volume, mute, microphone — `wpctl` (PipeWire/WirePlumber).
- Brightness — `brightnessctl`.
- Player (next/prev/play-pause) — `playerctl`.

## Helper scripts (`.local/bin`)

| Script                      | Purpose                                                                                                                                                                                       |
| --------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `themesw`                   | Runs the executable units from `~/.config/themesw/units` (gtk, waybar, dock, rofi, swaync) with a `dark`/`light` argument and alternates the theme. `themesw --current` shows the current one |
| `toggle_rofi`               | Runs a command if rofi is not open, otherwise closes rofi                                                                                                                                     |
| `auto_walls` / `autowalls/` | Automatic wallpaper changer (`awww`) with ASUS keyboard backlight sync (`asusctl`); settings in `.config/auto_walls/config.json`                                                              |
| `caffeine`                  | Toggle idle inhibition (`--on`, `--off`, `--is-running`)                                                                                                                                      |
| `mictoggle`                 | Toggle the microphone (`--silent`, `--is-muted`)                                                                                                                                              |
| `powerprofile`              | Switch the power profile (`--get`, `--toggle-quiet`, `--is-quiet`)                                                                                                                            |

## Lock screen (`hyprlock.conf`)

Blurred screenshot as the background, a clock (Cascadia Code, 120 px), an avatar from `~/.config/.face.jpg` and a password input field.

## Dependencies

`hyprland` (with Lua config support), `hyprlock`, `hyprshot`, `waybar`, `rofi`, `swaync`, `awww` (`awww-daemon`), `nwg-dock-hyprland`, `kitty`, `thunar`, `google-chrome-stable`, `wpctl` (PipeWire), `brightnessctl`, `playerctl`, `fish`, `Cascadia Code`, a Nerd Font; optionally `asusctl` and `ly`.

## Installation

```sh
git clone <repo-url> ~/hyprland-dots
cd ~/hyprland-dots
# put the needed directories into $HOME (copy or symlink), for example:
ln -s ~/hyprland-dots/.config/hypr ~/.config/hypr
ln -s ~/hyprland-dots/.local/bin/* ~/.local/bin/
```

The config is applied on the next Hyprland start or with `hyprctl reload`.

## Notes

- `Super + Shift + V` is bound twice (clipboard and icons), so only one of the bindings will actually take effect.
- `deco.lua` contains the `hl.config({ general, decoration, animations })` block twice.
- The wallpaper changer's `config.json` points to `/home/tears666/wals/` — check the username and path.
- Sizes and positions in `windowrule.lua` (`TOP_RIGHT`, `BOTTOM_RIGHT`, etc.) assume a 1920x1080 resolution.
