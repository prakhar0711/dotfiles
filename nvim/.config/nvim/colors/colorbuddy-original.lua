require("colorbuddy").colorscheme("gruvbuddy")

local colorbuddy = require("colorbuddy")
local Color = colorbuddy.Color
local Group = colorbuddy.Group
local c = colorbuddy.colors
local g = colorbuddy.groups
local s = colorbuddy.styles

Color.new("white", "#f2e5bc")
Color.new("red", "#cc6666")
Color.new("pink", "#fef601")
Color.new("green", "#99cc99")
Color.new("yellow", "#e6eb8c")
Color.new("blue", "#81a2be")
Color.new("aqua", "#8ec07c")
Color.new("cyan", "#8abeb7")
Color.new("purple", "#8e6fbd")
Color.new("violet", "#b294bb")
Color.new("orange", "#de935f")
Color.new("brown", "#a3685a")

Color.new("seagreen", "#698b69")
Color.new("turquoise", "#698b69")

-- Surface / UI hierarchy (Kanagawa-style layering over #111111)
Color.new("background", "#111111")
Color.new("gray0", "#111111")
Color.new("bg_dim", "#161616")
Color.new("bg_float", "#1c1c1c")
Color.new("bg_visual", "#3a3a3a")
Color.new("bg_search", "#2d333b")
Color.new("border", "#3a3a3a")
Color.new("gray_comment", "#666562")
Color.new("gray_punct", "#dcdcdc")

-- Core UI & Window Layering
Group.new("Normal", c.superwhite, c.gray0)
Group.new("NormalFloat", c.superwhite, c.bg_float)
Group.new("FloatBorder", c.border, c.bg_float)
Group.new("FloatTitle", c.yellow, c.bg_float, s.bold)
Group.new("WinSeparator", c.border, nil)
Group.new("CursorLine", nil, c.bg_dim)
Group.new("CursorLineNr", c.yellow, nil, s.bold)
Group.new("LineNr", c.gray_comment, nil)
Group.new("SignColumn", c.gray_comment, c.gray0)
Group.new("Visual", nil, c.bg_visual)
Group.new("Search", c.fg, c.bg_search)
Group.new("IncSearch", c.gray0, c.orange, s.bold)
Group.new("MatchParen", c.orange, c.bg_visual, s.bold)
Group.new("NonText", c.border, nil)
Group.new("EndOfBuffer", c.border, nil)
Group.new("Pmenu", c.fg_dim, c.bg_float)
Group.new("PmenuSel", c.fg, c.bg_visual, s.bold)
Group.new("PmenuThumb", nil, c.border)
-- Statusline
Group.new("StatusLine", c.fg, c.bg_float)
Group.new("StatusLineNC", c.gray_comment, c.bg_dim)

Group.new("@constant", c.orange, nil, s.none)
Group.new("@function", c.yellow, nil, s.none)
Group.new("@function.bracket", g.Normal, g.Normal)
Group.new("@keyword", c.violet, nil, s.none)
Group.new("@keyword.faded", g.nontext.fg:light(), nil, s.none)
Group.new("@property", c.blue)
Group.new("@variable", c.superwhite, nil)
Group.new("@variable.builtin", c.purple:light():light(), g.Normal)

Group.new("@function.call.lua", c.blue:dark(), nil, nil)

Group.new("@comment", c.gray_comment, nil, s.none)
Group.new("Comment", c.gray_comment, nil, s.none)

Group.new("BlinkCmpMenuBorder", c.border, c.bg_float)
Group.new("BlinkCmpDocBorder", c.border, c.bg_float)

local leetcode_fix = vim.api.nvim_create_augroup("LeetCodeHighlightFix", { clear = true })
vim.api.nvim_create_autocmd({ "ColorScheme", "BufEnter", "BufWinEnter", "TextChanged" }, {
	group = leetcode_fix,
	callback = function()
		vim.defer_fn(function()
			vim.api.nvim_set_hl(0, "leetcode_dyn_p", { fg = "#dcdcdc", bg = "#1c1c1c" })
			vim.api.nvim_set_hl(0, "leetcode_dyn_pre", { fg = "#666562", bg = "#1c1c1c" })
			vim.api.nvim_set_hl(0, "leetcode_dyn_p_code", { fg = "#dcdcdc", bg = "#1c1c1c" })
			vim.api.nvim_set_hl(0, "leetcode_dyn_ul_li", { fg = "#666562", bg = "#1c1c1c" })
			vim.api.nvim_set_hl(0, "leetcode_normal", { fg = nil, bg = "#1c1c1c" })
			vim.api.nvim_set_hl(0, "leetcode_case_focus_ok", { fg = "#000000", bg = "#99cc99" })
			vim.api.nvim_set_hl(0, "leetcode_dyn_div_p_span", { fg = "#666562", bg = "#1c1c1c" })
			vim.api.nvim_set_hl(0, "leetcode_dyn_div_ul_li", { fg = "#666562", bg = "#1c1c1c" })
			vim.api.nvim_set_hl(0, "leetcode_dyn_div", { fg = "#666562", bg = "#1c1c1c" })
		end, 100)
	end,
})
