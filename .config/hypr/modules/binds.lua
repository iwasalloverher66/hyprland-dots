local terminal = "kitty"
local fileManager = "Thunar"
local browser = "google-chrome-stable "
local menu = os.getenv("HOME") .. "/.config/rofi/bin"
local toggle_rofi = menu .. ""
local scripts = "~/.local/bin/"
local rofi_scripts = "~/.config/rofi/bin/"

local mainMod = "SUPER"

local function toggle_rofi(cmd)
    return hl.dsp.exec_cmd(scripts .. "toggle_rofi " .. cmd)
end
local function toggle_rofi_script(script_name)
    return toggle_rofi(rofi_scripts .. script_name)
end
local function run(cmd, window_rules)
    return hl.dsp.exec_cmd(cmd, window_rules)
end

local function run_script(script_name)
    return hl.dsp.exec_cmd(scripts .. script_name)
end

hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("~/.config/waybar/scripts/launch.sh"))

hl.bind("SUPER + R", toggle_rofi_script("drun")) --Applicationlauncher
hl.bind("SUPER + SHIFT + V", toggle_rofi_script("clipboard")) -- Clipboard menu
hl.bind("SUPER + SHIFT + E", toggle_rofi_script("filebrowser")) -- Tiny dmenu like fikebrowser at the top
hl.bind("SUPER + ESCAPE", toggle_rofi_script("logout")) -- Logout menu
hl.bind("SUPER + SHIFT + R", toggle_rofi_script("run")) -- Raw commands launcher
hl.bind("SUPER + SHIFT + V", toggle_rofi_script("icons")) -- Nerd font glyphs picker
hl.bind("SUPER + SHIFT + Y", run_script("themesw"))
hl.bind("SUPER + T", toggle_rofi(".local/bin/autowalls/auto_walls.py rofi"))


-- Hyprshot config
-- Папка сохранения скриншотов (необязательно, по умолчанию ~/Pictures)
hl.env("HYPRSHOT_DIR", os.getenv("HOME") .. "/Pictures/Screenshots")

-- Выделенная область (Print)
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("hyprshot -m region"))

-- Активное окно / выбор окна (Super + Print)
hl.bind(mainMod .. "+ S", hl.dsp.exec_cmd("hyprshot -m window"))


-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
for i = 1, 10 do
    local key = (i == 10) and "0" or tostring(i)
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Example special workspace (scratchpad)
-- hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
-- hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag())
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize())

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
