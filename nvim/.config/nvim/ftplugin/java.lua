local jdtls = require("jdtls")
local jdtls_setup = require("jdtls.setup")

-- =============================================================================
-- ROOT DETECTION
-- =============================================================================

local root_markers = {
	"mvnw",
	"gradlew",
	"pom.xml",
	"build.gradle",
	"build.gradle.kts",
	"settings.gradle",
	"settings.gradle.kts",
	".git",
}

local root_dir = jdtls_setup.find_root(root_markers)

-- Standalone Java file fallback
if not root_dir then
	root_dir = vim.fn.expand("%:p:h")
end

-- =============================================================================
-- WORKSPACE
-- =============================================================================

-- Unique workspace for each project/root directory
local project_name = vim.fs.basename(root_dir) .. "-" .. vim.fn.sha256(root_dir):sub(1, 12)

local workspace_dir = vim.fn.stdpath("cache") .. "/jdtls/workspace/" .. project_name

vim.fn.mkdir(workspace_dir, "p")

-- =============================================================================
-- CAPABILITIES
-- =============================================================================

local capabilities = require("blink.cmp").get_lsp_capabilities(vim.lsp.protocol.make_client_capabilities())

-- =============================================================================
-- JDTLS CONFIGURATION
-- =============================================================================

local config = {
	cmd = {
		vim.fn.stdpath("data") .. "/mason/bin/jdtls",
		"-data",
		workspace_dir,
	},

	root_dir = root_dir,

	capabilities = capabilities,

	settings = {
		java = {
			eclipse = {
				downloadSources = true,
			},

			maven = {
				downloadSources = true,
			},

			references = {
				includeDecompiledSources = true,
			},

			configuration = {
				updateBuildConfiguration = "interactive",
			},

			implementationsCodeLens = {
				enabled = true,
			},

			referencesCodeLens = {
				enabled = true,
			},

			format = {
				enabled = true,
			},

			inlayHints = {
				parameterNames = {
					enabled = "all",
				},
			},
		},
	},

	flags = {
		allow_incremental_sync = true,
	},
}

-- =============================================================================
-- START JDTLS
-- =============================================================================

jdtls.start_or_attach(config)

-- =============================================================================
-- JAVA KEYMAPS
-- =============================================================================

local bufnr = vim.api.nvim_get_current_buf()

local map = function(mode, lhs, rhs, desc)
	vim.keymap.set(mode, lhs, rhs, {
		buffer = bufnr,
		silent = true,
		desc = "Java: " .. desc,
	})
end

map("n", "<leader>jo", jdtls.organize_imports, "Organize Imports")

map("n", "<leader>jv", jdtls.extract_variable, "Extract Variable")

map("v", "<leader>jv", function()
	jdtls.extract_variable(true)
end, "Extract Variable")

map("v", "<leader>jm", function()
	jdtls.extract_method(true)
end, "Extract Method")

map("n", "<leader>jt", jdtls.test_nearest_method, "Run Nearest Test")

map("n", "<leader>jT", jdtls.test_class, "Run Test Class")

map("n", "<leader>rj", function()
	vim.cmd.write()

	local java_file = vim.fn.expand("%:p")

	vim.cmd("vsplit | terminal java " .. vim.fn.shellescape(java_file))
	vim.cmd("startinsert")
end, "Run Current File")

-- =============================================================================
-- FORMAT ON SAVE
-- =============================================================================

vim.api.nvim_create_autocmd("BufWritePre", {
	buffer = bufnr,
	callback = function()
		vim.lsp.buf.format({
			async = false,
			timeout_ms = 3000,
		})
	end,
})
