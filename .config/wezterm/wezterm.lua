-- Keep this file minimal: config values and module wiring only.
-- New behavior belongs in its own *.lua module with an M.setup() entry point,
-- required from the setup block at the bottom.

---@type Wezterm
local wezterm = require('wezterm')

-- This will hold the configuration.
---@class Config
local config = wezterm.config_builder()

config.color_scheme = 'Catppuccin Macchiato'
config.font = wezterm.font('Monaspace Neon NF')
config.font_rules = {
    {
        intensity = 'Normal',
        italic = true,
        font = wezterm.font('Monaspace Radon NF', { style = 'Normal' }),
    },
    {
        intensity = 'Bold',
        italic = true,
        font = wezterm.font('Monaspace Radon NF', { style = 'Normal', weight = 'Bold' }),
    },
}
config.font_size = 17.0
config.line_height = 1.1
config.window_frame = {
    font = wezterm.font('Roboto'),
    font_size = 17.0,
}
-- The tab bar carries agent handles now, one tab per agent, so the default
-- tab_max_width of 16 would truncate them — and a truncated handle is the one
-- thing INV-28 forbids. Raise this rather than shortening a title if a longer
-- handle ever stops fitting.
config.tab_max_width = 32
-- No new-tab button: agent tabs are minted by `agent open`, and a plain tab is
-- cmd-t.
config.show_new_tab_button_in_tab_bar = false
config.quit_when_all_windows_are_closed = false
-- Replaces WezTerm's default list. ssh/tsh are here so closing a remote or
-- VM agent's tab (a view; the agent keeps running) does not ask either.
config.skip_close_confirmation_for_processes_named = { 'bash', 'sh', 'zsh', 'tmux', 'ssh', 'tsh' }
config.default_prog = { '/opt/homebrew/bin/zsh', '-li' }
config.adjust_window_size_when_changing_font_size = false
config.initial_cols = 120
config.initial_rows = 36
config.scrollback_lines = 100000
config.enable_scroll_bar = true
config.window_decorations = 'RESIZE'
config.harfbuzz_features = { 'calt=1', 'clig=1', 'liga=1' }
config.warn_about_missing_glyphs = false
-- Unicode 14 width rules, so an emoji + VS16 (U+FE0F) is two columns, as tmux
-- (variation-selector-always-wide, on by default) and Claude Code count it. At
-- the default (9) WezTerm draws it in one, every later cell on the line lands
-- one column off tmux's grid, and the screen garbles until a full redraw.
config.unicode_version = 14
config.window_padding = { top = 0, left = 0 }

package.path = wezterm.home_dir .. '/projects/harness/wezterm/?.lua;' .. package.path

-- Setup modules
require('keys').setup(config)
require('launch_menu').setup(config)
require('transparency').setup(config)
require('quake').setup(config)
require('hyperlinks').setup()
require('tab_colors').setup()
require('file_picker').setup()
require('workspace_switcher').setup()
require('workspace_mru').setup()
require('default_workspace').setup()
require('respawn_window').setup()
require('status').setup()
require('harness').setup()

-- and finally, return the configuration to wezterm
return config
