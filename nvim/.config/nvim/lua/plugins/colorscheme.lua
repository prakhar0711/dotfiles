return {
	-- =====================================================================
	-- 1. VAGUE NEON COLORSCHEME
	-- =====================================================================
	{
		"vague2k/vague.nvim",
		lazy = true,
		config = function()
			require("vague").setup({
				italic = false,
				on_highlights = function(hl, colors)
					-- =====================================================================
					-- INLINE DIAGNOSTICS (VIRTUAL TEXT) STYLING
					-- =====================================================================
					-- These add a subtle, colored background box behind the inline text
					-- at the end of the line so they stand out clearly from your code.

					-- Error: Bright red text with a very dark reddish background
					-- hl.DiagnosticVirtualTextError = { fg = "#ff5370", bg = "#2b181c" }

					-- Warning: Yellow/Orange text with a dark yellowish/brown background
					-- hl.DiagnosticVirtualTextWarn  = { fg = "#ffcb6b", bg = "#2b2318" }

					-- Info: Blue text with a dark bluish background
					-- hl.DiagnosticVirtualTextInfo  = { fg = "#82aaff", bg = "#18212f" }

					-- Hint: Green text with a dark greenish background
					-- hl.DiagnosticVirtualTextHint  = { fg = "#c3e88d", bg = "#1a251f" }

					-- Optional: If you also want to make sure the squiggly underlines
					-- under the actual broken code pop out more:
					-- hl.DiagnosticUnderlineError = { sp = "#ff5370", undercurl = true }
					-- hl.DiagnosticUnderlineWarn  = { sp = "#ffcb6b", undercurl = true }
					-- hl.DiagnosticUnderlineInfo  = { sp = "#82aaff", undercurl = true }
					-- hl.DiagnosticUnderlineHint  = { sp = "#c3e88d", undercurl = true }
					-- =====================================================================
					-- CUSTOM TABLINE STYLING FOR VAGUE (Only applies when using Vague)
					-- =====================================================================
					-- Active, current tab: stands out with stark white text and a clean dark blue highlight
					-- hl.TabLineSel = { fg = "#000000", bg = "#8AEEF0", bold = false }

					-- Inactive background tabs: muted text color with a flat dark grey canvas
					-- hl.TabLine = { fg = "#5c6370", bg = "#0f111a" }

					-- Empty right-hand spacer area: visually matches the inactive background
					-- hl.TabLineFill = { bg = "#0f111a" }
				end,
				colors = {
					bg = "#141415",
					inactiveBg = "#1c1c24",
					fg = "#cdcdcd",
					floatBorder = "#878787",
					line = "#252530",
					comment = "#606079",
					builtin = "#98d3ca",
					-- error = "#c48282",
					string = "#e8b589",
					number = "#e0a363",
					property = "#b1b1e2",
					constant = "#9898ce",
					parameter = "#c697c9",
					visual = "#333738",
					-- func = "#d8647e",
					-- func = "#eb6f92",
					warning = "#f3be7c",
					hint = "#7e98e8",
					operator = "#90a0b5",
					keyword = "#6e94b2",
					type = "#9bb4bc",
					search = "#405065",
					plus = "#7fa563",
					delta = "#f3be7c",
				},
				style = {
					boolean = "none",
					number = "none",
					float = "none",
					error = "none",
					comments = "none",
					conditionals = "none",
					functions = "none",
					headings = "none",
					operators = "none",
					strings = "none",
					variables = "none",
					keywords = "none",
					keyword_return = "none",
					keywords_loop = "none",
					keywords_label = "none",
					keywords_exception = "none",
					builtin_constants = "none",
					builtin_functions = "none",
					builtin_types = "none",
					builtin_variables = "none",
				},
				transparent = true,
			})
		end,
	},

	-- =====================================================================
	-- 2. GRUVBOX MATERIAL
	-- =====================================================================
	{
		"sainnhe/gruvbox-material",
		lazy = true,
		config = function()
			vim.g.gruvbox_material_enable_italic = false
			vim.g.gruvbox_material_transparent_background = 1
			vim.g.gruvbox_material_background = "hard"
		end,
	},

	-- =====================================================================
	-- 3. KANAGAWA
	-- =====================================================================
	{
		"rebelot/kanagawa.nvim",
		lazy = true,
		opts = {
			dimInactive = false,
			functionStyle = { italic = false },
			keywordStyle = { italic = false },
			transparent = false,
			colors = {
				theme = { all = { ui = { bg_gutter = "none" } } },
				palette = { sumiInk1 = "none", samuraiRed = "#C34043", roninYellow = "#DCA561" }, -- Wrapped syntax string
			},
			overrides = function(colors)
				local theme = colors.theme
				local makeDiagnosticColor = function(color)
					local c = require("kanagawa.lib.color")
					return { fg = color, bg = c(color):blend(theme.ui.bg, 0.95):to_hex() }
				end
				return {
					-- DiagnosticVirtualTextHint = makeDiagnosticColor(theme.diag.hint),
					-- DiagnosticVirtualTextInfo = makeDiagnosticColor(theme.diag.info),
					-- DiagnosticVirtualTextWarn = makeDiagnosticColor(theme.diag.warning),
					-- DiagnosticVirtualTextError = makeDiagnosticColor(theme.diag.error),
					-- BlinkCmpMenu = { fg = theme.ui.float.fg_border, bg = "NONE" },
					-- BlinkCmpMenuBorder = { fg = theme.ui.float.fg_border, bg = "NONE" },
					-- BlinkCmpDoc = { fg = theme.ui.float.fg_border, bg = "NONE" },
					-- BlinkCmpDocBorder = { fg = theme.ui.float.fg_border, bg = "NONE" },
					-- BlinkCmpSignatureHelp = { fg = theme.ui.float.fg_border, bg = "NONE" },
					-- BlinkCmpSignatureHelpBorder = { fg = theme.ui.float.fg_border, bg = "NONE" },
				}
			end,
		},
		config = function(_, opts)
			require("kanagawa").setup(opts)
		end,
	},

	-- =====================================================================
	-- 4. TAIRIKI
	-- =====================================================================
	{
		"deparr/tairiki.nvim",
		lazy = true,
		config = function()
			require("tairiki").setup({
				palette = "dark",
				transparent = false,
				terminal = true,
				end_of_buffer = true,
				visual_bold = true,
				cmp_itemkind_reverse = true,
				diagnostics = {
					darker = true,
					background = true,
					undercurl = true,
				},
				code_style = {
					comments = { italic = false },
					conditionals = {},
					keywords = {},
					functions = {},
					strings = {},
					variables = {},
					parameters = {},
					types = {},
				},
				plugins = {
					treesitter = true,
					semantic_tokens = true,
				},
			})
		end,
	},

	{
		"rose-pine/neovim",
		lazy = true,
		name = "rose-pine",
		opts = {
			dim_inactive_windows = true,
			styles = { transparency = false },
		},
	},
	{
		"tjdevries/colorbuddy.nvim",
		lazy = false,
		priority = 1000,
		config = function()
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
			Color.new("gray_punct", "#7a7872")

			-- Softened, cohesive gruvbuddy foreground palette
			Color.new("fg", "#dcd7ba") -- Warm parchment white (less harsh than #fafafa)
			Color.new("fg_dim", "#a8a492") -- Slightly muted text (parameters, secondary UI)
			Color.new("red", "#c4746e") -- Muted crimson (errors, special keywords)
			Color.new("orange", "#cc9268") -- Warm terracotta (constants, numbers, booleans)
			Color.new("yellow", "#d8de8a") -- Your muted yellow-green (functions, titles)
			Color.new("green", "#8ea885") -- Sage green (strings)
			Color.new("aqua", "#7aa89f") -- Muted teal (types, classes)
			Color.new("cyan", "#7fb4ca") -- Soft slate cyan (escape chars, regex, hints)
			Color.new("blue", "#7e9cd8") -- Calm steel blue (properties, fields, method calls)
			Color.new("violet", "#957fb8") -- Soft lavender (keywords, control flow)
			Color.new("purple", "#938aa9") -- Dusty purple (builtins, self/this)
			Color.new("brown", "#9c6f5f") -- Warm earth (annotations, attributes)
			Color.new("pink", "#c4746e") -- Tamed old #fef601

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

			-- blink.cmp menu (minimal, cohesive with gruvbuddy)
			Group.new("BlinkCmpMenu", c.fg_dim, c.bg_float)
			Group.new("BlinkCmpMenuBorder", c.border, c.bg_float)
			Group.new("BlinkCmpMenuSelection", c.fg, c.bg_visual, s.bold)
			Group.new("BlinkCmpLabel", c.fg_dim, nil, s.none)
			Group.new("BlinkCmpLabelMatch", c.yellow, nil, s.bold) -- Highlights typed characters (e.g. "print")
			Group.new("BlinkCmpLabelDescription", c.gray_comment, nil, s.none)
			Group.new("BlinkCmpLabelDetail", c.gray_comment, nil, s.none)
			Group.new("BlinkCmpSource", c.gray_comment, nil, s.none) -- Keeps [LSP] / [SNIPPETS] subtle

			-- Documentation popup on the right
			-- Markdown prose & structure inside blink.cmp doc popup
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
			-- Kind icons & text (matches your syntax palette)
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

			-- Comments & Punctuation (recede so logic pops)
			Group.new("Comment", c.gray_comment, nil, s.none)
			Group.new("Delimiter", c.gray_punct, nil, s.none)
			Group.new("Operator", c.fg_dim, nil, s.none)

			-- Core Syntax Hierarchy (no more neutral white soup)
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

			-- Treesitter (covers all modern languages: Java, Lua, Rust, C++, TS, Python)
			Group.new("@variable", c.fg, nil, s.none)
			Group.new("@variable.builtin", c.purple, nil, s.none)
			Group.new("@variable.parameter", c.fg_dim, nil, s.none)
			Group.new("@variable.member", c.blue, nil, s.none)
			Group.new("@property", c.blue, nil, s.none)
			Group.new("@field", c.blue, nil, s.none)

			Group.new("@function", c.yellow, nil, s.none)
			Group.new("@function.call", c.blue, nil, s.none)
			Group.new("@function.method", c.yellow, nil, s.none)
			Group.new("@function.method.call", c.blue, nil, s.none)
			Group.new("@function.builtin", c.cyan, nil, s.none)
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

			-- LSP Semantic Tokens (prevents LSP from overwriting Treesitter with plain white)
			Group.link("@lsp.type.class", g["@type"])
			Group.link("@lsp.type.interface", g["@type"])
			Group.link("@lsp.type.struct", g["@type"])
			Group.link("@lsp.type.enum", g["@type"])
			Group.link("@lsp.type.type", g["@type"])
			Group.link("@lsp.type.typeParameter", g["@type"])
			Group.link("@lsp.type.function", g["@function"])
			Group.link("@lsp.type.method", g["@function.method"])
			Group.link("@lsp.type.property", g["@property"])
			Group.link("@lsp.type.parameter", g["@variable.parameter"])
			Group.link("@lsp.type.variable", g["@variable"])
			Group.link("@lsp.type.enumMember", g["@constant"])
			Group.link("@lsp.type.decorator", g["@attribute"])
			Group.link("@lsp.type.keyword", g["@keyword"])
			Group.link("@lsp.typemod.variable.readonly", g["@constant"])

			-- Diagnostics (muted, readable)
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
						vim.api.nvim_set_hl(0, name, { fg = "#dcd7ba" })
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
		end,
	},
	-- original gruvbuddy
	-- {
	-- 	"tjdevries/colorbuddy.nvim",
	-- 	config = function()
	-- 		require("colorbuddy").colorscheme("gruvbuddy")
	--
	-- 		local colorbuddy = require("colorbuddy")
	-- 		local Color = colorbuddy.Color
	-- 		local Group = colorbuddy.Group
	-- 		local c = colorbuddy.colors
	-- 		local g = colorbuddy.groups
	-- 		local s = colorbuddy.styles
	--
	-- 		Color.new("white", "#f2e5bc")
	-- 		Color.new("red", "#cc6666")
	-- 		Color.new("pink", "#fef601")
	-- 		Color.new("green", "#99cc99")
	-- 		Color.new("yellow", "#e6eb8c")
	-- 		Color.new("blue", "#81a2be")
	-- 		Color.new("aqua", "#8ec07c")
	-- 		Color.new("cyan", "#8abeb7")
	-- 		Color.new("purple", "#8e6fbd")
	-- 		Color.new("violet", "#b294bb")
	-- 		Color.new("orange", "#de935f")
	-- 		Color.new("brown", "#a3685a")
	--
	-- 		Color.new("seagreen", "#698b69")
	-- 		Color.new("turquoise", "#698b69")
	--
	-- 		local background_string = "#111111"
	-- 		Color.new("background", background_string)
	-- 		Color.new("gray0", background_string)
	--
	-- 		Group.new("Normal", c.superwhite, c.gray0)
	-- 		-- Match your editor (#111111) or use a slightly lighter tone like "#1c1c1c"
	-- 		Color.new("float_bg", "#1c1c1c")
	-- 		Color.new("float_border", "#3a3a3a")
	--
	-- 		Group.new("NormalFloat", c.superwhite, c.float_bg)
	-- 		Group.new("FloatBorder", c.float_border, c.float_bg)
	-- 		Group.new("@constant", c.orange, nil, s.none)
	-- 		Group.new("@function", c.yellow, nil, s.none)
	-- 		Group.new("@function.bracket", g.Normal, g.Normal)
	-- 		Group.new("@keyword", c.violet, nil, s.none)
	-- 		Group.new("@keyword.faded", g.nontext.fg:light(), nil, s.none)
	-- 		Group.new("@property", c.blue)
	-- 		Group.new("@variable", c.superwhite, nil)
	-- 		Group.new("@variable.builtin", c.purple:light():light(), g.Normal)
	--
	-- 		-- I've always liked lua function calls to be blue. I don't know why.
	-- 		Group.new("@function.call.lua", c.blue:dark(), nil, nil)
	-- 		-- Fix leetcode.nvim dynamic paragraph text after it loads
	-- 		local leetcode_fix = vim.api.nvim_create_augroup("LeetCodeHighlightFix", { clear = true })
	-- 		vim.api.nvim_create_autocmd({ "ColorScheme", "BufEnter", "BufWinEnter", "TextChanged" }, {
	-- 			group = leetcode_fix,
	-- 			callback = function()
	-- 				vim.defer_fn(function()
	-- 					vim.api.nvim_set_hl(0, "leetcode_dyn_p", { fg = "#fafafa", bg = "#111111" })
	-- 				end, 100)
	-- 			end,
	-- 		})
	-- 	end,
	-- },
}
