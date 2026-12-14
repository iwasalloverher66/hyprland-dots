--###############
--## MONITORS ###
--###############
---@diagnostic disable: undefined-global

hl.monitor({
    output = "DP-1",
    mode = "1920x1080@165",
    position = "0x1080",
    scale = "1",
    transform =0,
})

hl.monitor({
  output = "DP-3",
  mode = "1920x1080@144",
  position = "0x0",
  scale = "1",
  transform = 2,
  bitdepth = 10,
})
