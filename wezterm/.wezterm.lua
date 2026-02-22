local wezterm = require 'wezterm'
local act = wezterm.action

return {
  ---------------------------------------------------------------------------
  -- GENERAL
  ---------------------------------------------------------------------------
  automatically_reload_config = true,
  check_for_updates = false,
  enable_wayland = false,

  -- IMPORTANT: Make Option (Alt) work properly for Helix on macOS
  send_composed_key_when_left_alt_is_pressed = true,
  send_composed_key_when_right_alt_is_pressed = true,

  ---------------------------------------------------------------------------
  -- FONT (CLEAN, READABLE, ICON-FRIENDLY)
  ---------------------------------------------------------------------------
  font = wezterm.font_with_fallback({
    {
      family = "JetBrainsMono Nerd Font Mono",
      weight = "Regular",
      harfbuzz_features = { "calt", "liga" },
    },
    "Symbols Nerd Font Mono",
  }),

  font_size = 11.0,
  line_height = 1.25,
  cell_width = 1.0,

  ---------------------------------------------------------------------------
  -- COLOR SCHEME (EASY ON THE EYES)
  ---------------------------------------------------------------------------
  color_scheme = "Catppuccin Mocha",

  -- Optional overrides for extra calm contrast
  -- colors = {
  --  cursor_bg = "#f5e0dc",
  --  cursor_border = "#f7e6e1",
  --  selection_bg = "#45475a",
  --  selection_fg = "#cdd6f4",
  -- },

 colors = {
    -- cursor matches Helix focus_nova accent
    cursor_bg = "#f5e0dc",
    cursor_border = "#f5e0dc",

    -- selection matches Helix active line / highlight
    selection_bg = "#45475a",
    selection_fg = "#cdd6f4",
  
    -- tab bar
    tab_bar = {
      background = "#1e1e2e",
      active_tab = { bg_color = "#313244", fg_color = "#f5e0dc" },
      inactive_tab = { bg_color = "#1e1e2e", fg_color = "#a6adc8" },
    },

    -- status line / info
    split = "#313244",
    background = "#1e1e2e",
    foreground = "#cdd6f4",
  },

  ---------------------------------------------------------------------------
  -- WINDOW
  ---------------------------------------------------------------------------
  window_decorations = "NONE", -- "RESIZE"
  window_background_opacity = 0.97,
  macos_window_background_blur = 20,

  window_padding = {
    left = 12,
    right = 12,
    top = 8,
    bottom = 8,
  },

  initial_cols = 120,
  initial_rows = 32,

  ---------------------------------------------------------------------------
  -- TAB BAR (MINIMAL)
  ---------------------------------------------------------------------------
  enable_tab_bar = true,
  hide_tab_bar_if_only_one_tab = false,
  tab_bar_at_bottom = true,
  use_fancy_tab_bar = false,

  ---------------------------------------------------------------------------
  -- CURSOR
  ---------------------------------------------------------------------------
  default_cursor_style = "BlinkingBlock",
  cursor_blink_rate = 700,

  ---------------------------------------------------------------------------
  -- SCROLLBACK
  ---------------------------------------------------------------------------
  scrollback_lines = 10000,

  ---------------------------------------------------------------------------
  -- PERFORMANCE
  ---------------------------------------------------------------------------
  front_end = "WebGpu",
  max_fps = 120,
  animation_fps = 60,

  ---------------------------------------------------------------------------
  -- KEYBINDINGS (TERMINAL-NATIVE, HELIX-FRIENDLY)
  ---------------------------------------------------------------------------
  disable_default_key_bindings = false,

  keys = {
    -- Pane splits
    { key = "d", mods = "CMD", action = act.SplitHorizontal { domain = "CurrentPaneDomain" } },
    { key = "D", mods = "CMD|SHIFT", action = act.SplitVertical { domain = "CurrentPaneDomain" } },

    -- Pane navigation (hjkl-style)
    { key = "h", mods = "CMD|ALT", action = act.ActivatePaneDirection "Left" },
    { key = "j", mods = "CMD|ALT", action = act.ActivatePaneDirection "Down" },
    { key = "k", mods = "CMD|ALT", action = act.ActivatePaneDirection "Up" },
    { key = "l", mods = "CMD|ALT", action = act.ActivatePaneDirection "Right" },

    -- Pane resizing
    { key = "h", mods = "CMD|CTRL", action = act.AdjustPaneSize { "Left", 5 } },
    { key = "j", mods = "CMD|CTRL", action = act.AdjustPaneSize { "Down", 5 } },
    { key = "k", mods = "CMD|CTRL", action = act.AdjustPaneSize { "Up", 5 } },
    { key = "l", mods = "CMD|CTRL", action = act.AdjustPaneSize { "Right", 5 } },

    -- Close pane safely
    { key = "w", mods = "CMD", action = act.CloseCurrentPane { confirm = true } },

    -- New tab
    { key = "t", mods = "CMD", action = act.SpawnTab "CurrentPaneDomain" },

    -- Tab navigation
    { key = "Tab", mods = "CTRL", action = act.ActivateTabRelative(1) },
    { key = "Tab", mods = "CTRL|SHIFT", action = act.ActivateTabRelative(-1) },

    -- Font size control
    { key = "+", mods = "CMD", action = act.IncreaseFontSize },
    { key = "-", mods = "CMD", action = act.DecreaseFontSize },
    { key = "0", mods = "CMD", action = act.ResetFontSize },

    -- Quick command palette
    { key = "P", mods = "CMD|SHIFT", action = act.ActivateCommandPalette },
        {
      key = "Enter",
      mods = "CTRL|SHIFT",
      action = wezterm.action.SplitVertical { domain = "CurrentPaneDomain" },
    },
    {
      key = "d",
      mods = "CTRL|SHIFT",
      action = wezterm.action.SplitHorizontal { domain = "CurrentPaneDomain" },
    },
  },

  ---------------------------------------------------------------------------
  -- COPY MODE (VI-STYLE)
  ---------------------------------------------------------------------------
  quick_select_patterns = {
    "[0-9a-fA-F]{7,40}", -- git hashes
    "\\b\\w+://\\S+\\b", -- URLs
  },

  ---------------------------------------------------------------------------
  -- MISC QUALITY OF LIFE
  ---------------------------------------------------------------------------
  audible_bell = "SystemBeep",
  visual_bell = {
    fade_in_function = "EaseIn",
    fade_in_duration_ms = 150,
    fade_out_function = "EaseOut",
    fade_out_duration_ms = 150,
  },
}
