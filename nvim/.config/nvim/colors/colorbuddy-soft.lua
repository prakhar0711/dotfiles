require("colorbuddy").colorscheme("gruvbuddy")

local colorbuddy = require("colorbuddy")
local Color = colorbuddy.Color
local Group = colorbuddy.Group
local c = colorbuddy.colors
local g = colorbuddy.groups
local s = colorbuddy.styles

-- Surface / UI hierarchy (Kanagawa-style layering over #111111)
Color.new("background", "#111111")
Color.new("gray0", "#111111")
Color.new("bg_dim", "#161616")
Color.new("bg_float", "#1a1a1a")
Color.new("bg_visual", "#252528")
Color.new("bg_search", "#2d333b")
Color.new("border", "#323236")
Color.new("gray_comment", "#666562")
Color.new("gray_punct", "#dcdcdc")
-- Color.new("gray_punct", "#80807a")

-- Softened, cohesive gruvbuddy foreground palette
Color.new("fg", "#dcdcdc")
Color.new("fg_dim", "#a8a492")
Color.new("red", "#cc6666")
Color.new("orange", "#cc9268")
Color.new("yellow", "#d8de8a")
Color.new("green", "#8ea885")
Color.new("aqua", "#7aa89f")
Color.new("cyan", "#7fb4ca")
Color.new("blue", "#7e9cd8")
Color.new("violet", "#957fb8")
Color.new("purple", "#938aa9")
Color.new("brown", "#9c6f5f")

-- Core UI & Window Layering
Group.new("Normal", c.fg, c.gray0)
Group.new("NormalFloat", c.fg, c.bg_float)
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
Group.new("EndOfBuffer", c.gray0, nil)
Group.new("Pmenu", c.fg_dim, c.bg_float)
Group.new("PmenuSel", c.fg, c.bg_visual, s.bold)
Group.new("PmenuThumb", nil, c.border)

-- blink.cmp menu
Group.new("BlinkCmpMenu", c.fg_dim, c.bg_float)
Group.new("BlinkCmpMenuBorder", c.border, c.bg_float)
Group.new("BlinkCmpMenuSelection", c.fg, c.bg_visual, s.bold)
Group.new("BlinkCmpLabel", c.fg_dim, nil, s.none)
Group.new("BlinkCmpLabelMatch", c.yellow, nil, s.bold)
Group.new("BlinkCmpLabelDescription", c.gray_comment, nil, s.none)
Group.new("BlinkCmpLabelDetail", c.gray_comment, nil, s.none)
Group.new("BlinkCmpSource", c.gray_comment, nil, s.none)

Group.new("BlinkCmpDoc", c.fg, c.bg_float)
Group.new("BlinkCmpDocSeparator", c.border, c.bg_float)
Group.new("BlinkCmpSignatureHelp", c.fg, c.bg_float)
Group.new("BlinkCmpSignatureHelpActiveParameter", c.yellow, c.bg_visual, s.bold)

Group.new("@markup.heading.markdown", c.yellow, nil, s.bold)
Group.new("@markup.strong.markdown_inline", c.orange, nil, s.bold)
Group.new("@markup.italic.markdown_inline", c.violet, nil, s.none)
Group.new("@markup.raw.markdown_inline", c.cyan, c.bg_visual)
Group.new("@markup.link.label.markdown_inline", c.blue, nil, s.underline)
Group.new("@markup.list.markdown", c.red, nil, s.none)

Group.new("BlinkCmpKind", c.fg_dim, nil, s.none)
Group.new("BlinkCmpKindFunction", c.yellow, nil, s.none)
Group.new("BlinkCmpKindMethod", c.yellow, nil, s.none)
Group.new("BlinkCmpKindSnippet", c.green, nil, s.none)
Group.new("BlinkCmpKindStruct", c.aqua, nil, s.none)
Group.new("BlinkCmpKindClass", c.aqua, nil, s.none)
Group.new("BlinkCmpKindInterface", c.aqua, nil, s.none)
Group.new("BlinkCmpKindEnum", c.aqua, nil, s.none)
Group.new("BlinkCmpKindEnumMember", c.orange, nil, s.none)
Group.new("BlinkCmpKindVariable", c.fg, nil, s.none)
Group.new("BlinkCmpKindField", c.blue, nil, s.none)
Group.new("BlinkCmpKindProperty", c.blue, nil, s.none)
Group.new("BlinkCmpKindKeyword", c.violet, nil, s.none)
Group.new("BlinkCmpKindConstant", c.orange, nil, s.none)
Group.new("BlinkCmpKindModule", c.brown, nil, s.none)

-- Comments & Punctuation
Group.new("Comment", c.gray_comment, nil, s.none)
Group.new("Delimiter", c.gray_punct, nil, s.none)
Group.new("Operator", c.fg_dim, nil, s.none)

-- Core Syntax Hierarchy
Group.new("Identifier", c.fg, nil, s.none)
Group.new("Function", c.yellow, nil, s.none)
Group.new("Statement", c.violet, nil, s.none)
Group.new("Keyword", c.violet, nil, s.none)
Group.new("Conditional", c.violet, nil, s.none)
Group.new("Repeat", c.violet, nil, s.none)
Group.new("Return", c.red, nil, s.none)
Group.new("Exception", c.red, nil, s.none)
Group.new("Type", c.aqua, nil, s.none)
Group.new("StorageClass", c.violet, nil, s.none)
Group.new("Structure", c.aqua, nil, s.none)
Group.new("Constant", c.orange, nil, s.none)
Group.new("String", c.green, nil, s.none)
Group.new("Character", c.green, nil, s.none)
Group.new("Number", c.orange, nil, s.none)
Group.new("Boolean", c.orange, nil, s.none)
Group.new("Float", c.orange, nil, s.none)
Group.new("Special", c.cyan, nil, s.none)
Group.new("PreProc", c.brown, nil, s.none)

-- Treesitter
Group.new("@variable", c.fg, nil, s.none)
Group.new("@variable.builtin", c.purple, nil, s.none)
Group.new("@variable.parameter", c.fg_dim, nil, s.none)
Group.new("@variable.member", c.blue, nil, s.none)
Group.new("@property", c.blue, nil, s.none)
Group.new("@field", c.blue, nil, s.none)

Group.new("@function", c.yellow, nil, s.none)
Group.new("@function.call", c.yellow, nil, s.none)
Group.new("@function.method", c.yellow, nil, s.none)
Group.new("@function.method.call", c.yellow, nil, s.none)
Group.new("@function.builtin", c.blue, nil, s.none)
Group.new("@function.call.lua", c.blue:dark(), nil, s.none)
Group.new("@constructor", c.aqua, nil, s.none)

Group.new("@keyword", c.violet, nil, s.none)
Group.new("@keyword.return", c.red, nil, s.none)
Group.new("@keyword.exception", c.red, nil, s.none)
Group.new("@keyword.operator", c.red, nil, s.none)
Group.new("@keyword.import", c.brown, nil, s.none)
Group.new("@keyword.faded", c.gray_comment, nil, s.none)

Group.new("@type", c.aqua, nil, s.none)
Group.new("@type.builtin", c.aqua, nil, s.none)
Group.new("@attribute", c.brown, nil, s.none)
Group.new("@annotation", c.brown, nil, s.none)

Group.new("@constant", c.orange, nil, s.none)
Group.new("@constant.builtin", c.orange, nil, s.none)
Group.new("@number", c.orange, nil, s.none)
Group.new("@boolean", c.orange, nil, s.none)
Group.new("@string", c.green, nil, s.none)
Group.new("@string.escape", c.cyan, nil, s.none)
Group.new("@string.regex", c.cyan, nil, s.none)

Group.new("@operator", c.fg_dim, nil, s.none)
Group.new("@punctuation", c.gray_punct, nil, s.none)
Group.new("@punctuation.bracket", c.gray_punct, nil, s.none)
Group.new("@punctuation.delimiter", c.gray_punct, nil, s.none)
Group.new("@punctuation.special", c.cyan, nil, s.none)
Group.new("@comment", c.gray_comment, nil, s.none)

-- LSP Semantic Tokens
for _, group in ipairs(vim.fn.getcompletion("@lsp.type.", "highlight")) do
	vim.api.nvim_set_hl(0, group, {})
end

Group.link("@lsp.typemod.variable.readonly", g["@constant"])
vim.api.nvim_set_hl(0, "@lsp.mod.mutable", { underline = true })
vim.api.nvim_set_hl(0, "@lsp.mod.shadowing", { bold = true, underline = true })
vim.api.nvim_set_hl(0, "@lsp.mod.deprecated", { strikethrough = true })

-- Diagnostics
Group.new("DiagnosticError", c.red, nil, s.none)
Group.new("DiagnosticWarn", c.yellow, nil, s.none)
Group.new("DiagnosticInfo", c.blue, nil, s.none)
Group.new("DiagnosticHint", c.cyan, nil, s.none)

-- leetcode.nvim visibility fix
Group.new("leetcode_normal", c.fg, c.gray0)
Group.new("leetcode_p", c.fg, nil)
Group.new("leetcode_list", c.fg, nil)
Group.new("leetcode_header", c.yellow, nil, s.bold)
Group.new("leetcode_code", c.violet, c.bg_float)

local leetcode_fix = vim.api.nvim_create_augroup("LeetCodeHighlightFix", { clear = true })

local function fix_leetcode_highlights()
	for _, name in ipairs(vim.fn.getcompletion("leetcode_dyn", "highlight")) do
		if name:match("^leetcode_dyn") then
			vim.api.nvim_set_hl(0, name, { fg = "#dcdcdc" })
		end
	end
end

vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter", "TextChanged" }, {
	group = leetcode_fix,
	callback = function(args)
		if vim.bo[args.buf].filetype ~= "leetcode.nvim" then
			return
		end

		vim.defer_fn(fix_leetcode_highlights, 100)
	end,
})
