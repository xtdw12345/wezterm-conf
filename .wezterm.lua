local wezterm = require 'wezterm'
local config = wezterm.config_builder()

local is_arm = wezterm.target_triple:find("aarch64") ~= nil

-- ======================
-- 基础外观
-- ======================

config.color_scheme = 'Catppuccin Mocha'
config.font = wezterm.font('JetBrainsMono Nerd Font')
config.font_size = 15
config.window_background_opacity = 0.9
config.macos_window_background_blur = 20

config.hide_tab_bar_if_only_one_tab = true

config.window_padding = {
  left = 10,
  right = 10,
  top = 10,
  bottom = 10,
}

-- ======================
-- keys 统一在这里收集
-- ======================

config.keys = {}

local MOD = "CTRL|SHIFT"

-- 非 ARM：Ctrl+V 粘贴
if not is_arm then
  table.insert(config.keys, {
    key = "v",
    mods = "CTRL",
    action = wezterm.action.PasteFrom "Clipboard",
  })
end

-- 分屏：左右
table.insert(config.keys, {
  key = "d",
  mods = MOD,
  action = wezterm.action.SplitHorizontal {
    domain = "CurrentPaneDomain",
  },
})

-- 分屏：上下
table.insert(config.keys, {
  key = "s",
  mods = MOD,
  action = wezterm.action.SplitVertical {
    domain = "CurrentPaneDomain",
  },
})

-- Pane 切换
table.insert(config.keys, {
  key = "h",
  mods = MOD,
  action = wezterm.action.ActivatePaneDirection "Left",
})

table.insert(config.keys, {
  key = "j",
  mods = MOD,
  action = wezterm.action.ActivatePaneDirection "Down",
})

table.insert(config.keys, {
  key = "k",
  mods = MOD,
  action = wezterm.action.ActivatePaneDirection "Up",
})

table.insert(config.keys, {
  key = "l",
  mods = MOD,
  action = wezterm.action.ActivatePaneDirection "Right",
})

-- 新 Tab
table.insert(config.keys, {
  key = "t",
  mods = MOD,
  action = wezterm.action.SpawnTab "CurrentPaneDomain",
})

-- 关闭 Pane
table.insert(config.keys, {
  key = "w",
  mods = MOD,
  action = wezterm.action.CloseCurrentPane {
    confirm = true,
  },
})

-- Tab 切换
table.insert(config.keys, {
  key = "[",
  mods = MOD,
  action = wezterm.action.ActivateTabRelative(-1),
})

table.insert(config.keys, {
  key = "]",
  mods = MOD,
  action = wezterm.action.ActivateTabRelative(1),
})

-- 全屏
table.insert(config.keys, {
  key = "Enter",
  mods = MOD,
  action = wezterm.action.ToggleFullScreen,
})

return config