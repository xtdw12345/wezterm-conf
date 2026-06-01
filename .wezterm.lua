local wezterm = require 'wezterm'
local config = {}

-- ======================
-- 基础外观
-- ======================

config.color_scheme = 'Catppuccin Mocha'

config.font = wezterm.font('JetBrainsMono Nerd Font')
config.font_size = 15

config.window_background_opacity = 0.9

-- macOS 才生效（Windows会自动忽略）
config.macos_window_background_blur = 20

config.hide_tab_bar_if_only_one_tab = true

config.window_padding = {
  left = 10,
  right = 10,
  top = 10,
  bottom = 10,
}

-- ======================
-- 跨平台按键统一方案
-- ======================

-- 自动识别系统
local is_macos = wezterm.target_triple:find("apple") ~= nil

-- 统一 modifier（跨平台关键）
local MOD = "CTRL|SHIFT"

-- ======================
-- 快捷键
-- ======================

config.keys = {

  -- 分屏：左右
  {
    key = "d",
    mods = MOD,
    action = wezterm.action.SplitHorizontal {
      domain = "CurrentPaneDomain",
    },
  },

  -- 分屏：上下
  {
    key = "s",
    mods = MOD,
    action = wezterm.action.SplitVertical {
      domain = "CurrentPaneDomain",
    },
  },

  -- Pane 切换（Vim 风格）
  {
    key = "h",
    mods = MOD,
    action = wezterm.action.ActivatePaneDirection "Left",
  },
  {
    key = "j",
    mods = MOD,
    action = wezterm.action.ActivatePaneDirection "Down",
  },
  {
    key = "k",
    mods = MOD,
    action = wezterm.action.ActivatePaneDirection "Up",
  },
  {
    key = "l",
    mods = MOD,
    action = wezterm.action.ActivatePaneDirection "Right",
  },

  -- 新 Tab
  {
    key = "t",
    mods = MOD,
    action = wezterm.action.SpawnTab "CurrentPaneDomain",
  },

  -- 关闭 Pane
  {
    key = "w",
    mods = MOD,
    action = wezterm.action.CloseCurrentPane {
      confirm = true,
    },
  },

  -- Tab 切换
  {
    key = "[",
    mods = MOD,
    action = wezterm.action.ActivateTabRelative(-1),
  },
  {
    key = "]",
    mods = MOD,
    action = wezterm.action.ActivateTabRelative(1),
  },

  -- 全屏
  {
    key = "Enter",
    mods = MOD,
    action = wezterm.action.ToggleFullScreen,
  },
}

return config