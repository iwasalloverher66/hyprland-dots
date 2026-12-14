--################
--## AUTOSTART ###
--################

local home = os.getenv("HOME")

hl.on("hyprland.start", function()
    hl.exec_cmd("swaync")
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd(home .. "/.config/waybar/scripts/launch.sh")
end)
