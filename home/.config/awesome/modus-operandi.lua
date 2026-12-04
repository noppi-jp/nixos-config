local gfs = require("gears.filesystem")
local xresources = require("beautiful.xresources")
local assets = require("beautiful.theme_assets")
local dpi = xresources.apply_dpi

-- デフォルトテーマを継承する
local theme = dofile(
    gfs.get_themes_dir() .. "default/theme.lua"
)

-- Modus Operandi palette
local colors = {
    bg_main     = "#ffffff",
    bg_dim      = "#f2f2f2",
    bg_active   = "#c4c4c4",
    bg_inactive = "#e0e0e0",
    fg_main     = "#000000",
    fg_dim      = "#595959",
    fg_alt      = "#193668",
    border      = "#9f9f9f",
    red         = "#a60000",
    green       = "#006800",
    blue        = "#0031a9",
}

-- 基本設定
theme.font = "sans 10"

theme.bg_normal   = colors.bg_dim
theme.bg_focus    = colors.bg_active
theme.bg_urgent   = colors.red
theme.bg_minimize = colors.bg_inactive
theme.bg_systray  = theme.bg_normal

theme.fg_normal   = colors.fg_main
theme.fg_focus    = colors.fg_main
theme.fg_urgent   = colors.bg_main
theme.fg_minimize = colors.fg_dim

theme.useless_gap = dpi(3)

-- ウィンドウの枠
theme.border_width  = dpi(3)
theme.border_normal = colors.border
theme.border_focus  = colors.red
theme.border_marked = colors.red

-- ステータスバー
theme.wibar_bg = colors.bg_dim
theme.wibar_fg = colors.fg_main

-- タグリスト
theme.taglist_bg_focus    = colors.bg_active
theme.taglist_fg_focus    = colors.fg_main
theme.taglist_bg_occupied = colors.bg_dim
theme.taglist_fg_occupied = colors.blue
theme.taglist_bg_empty    = colors.bg_dim
theme.taglist_fg_empty    = colors.fg_dim
theme.taglist_bg_urgent   = colors.red
theme.taglist_fg_urgent   = colors.bg_main

-- タスクリスト
theme.tasklist_bg_normal   = colors.bg_dim
theme.tasklist_fg_normal   = colors.fg_main
theme.tasklist_bg_focus    = colors.bg_active
theme.tasklist_fg_focus    = colors.fg_main
theme.tasklist_bg_minimize = colors.bg_inactive
theme.tasklist_fg_minimize = colors.fg_dim

-- タイトルバー
theme.titlebar_bg_normal = colors.bg_inactive
theme.titlebar_fg_normal = colors.fg_dim
theme.titlebar_bg_focus  = colors.bg_active
theme.titlebar_fg_focus  = colors.fg_main

-- メニュー
theme.menu_bg_normal    = colors.bg_main
theme.menu_fg_normal    = colors.fg_main
theme.menu_bg_focus     = colors.bg_active
theme.menu_fg_focus     = colors.fg_main
theme.menu_border_color = colors.border

-- 通知
theme.notification_bg = colors.bg_main
theme.notification_fg = colors.fg_main
theme.notification_border_color = colors.border

-- ツールチップ
theme.tooltip_bg = colors.bg_main
theme.tooltip_fg = colors.fg_main
theme.tooltip_border_color = colors.border

-- ショートカットキー一覧
theme.hotkeys_bg = colors.bg_main
theme.hotkeys_fg = colors.fg_main
theme.hotkeys_border_color = colors.border
theme.hotkeys_modifiers_fg = colors.fg_alt

-- タグリストのアイコン
theme.taglist_squares_sel =
    assets.taglist_squares_sel(dpi(4), colors.fg_main)

theme.taglist_squares_unsel =
    assets.taglist_squares_unsel(dpi(4), colors.fg_dim)

-- AwesomeWMのロゴ
theme.awesome_icon = assets.awesome_icon(
    theme.menu_height,
    colors.bg_dim,
    colors.fg_main
)

-- レイアウトアイコンの再配色
theme = assets.recolor_layout(theme, colors.fg_main)

theme.wallpaper = function(s)
    require("gears").wallpaper.set("#dfe9ff")
end

return theme
