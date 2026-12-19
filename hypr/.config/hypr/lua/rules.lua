local workspace_assignments = {
	[1] = "^(kitty|Alacritty|foot|wezterm)$",
	[2] = "^([Ff]irefox|[Tt]horium|brave-origin)$",
	[3] = "^(org.gnome.Nautilus|org.kde.dolphin|luciole|dev.noctalia.luciole)$",
	[4] = "^([Ss]potify)$",
}

for ws, regex in pairs(workspace_assignments) do
	hl.window_rule({
		name = "assign-workspace-" .. ws,
		match = { class = regex },
		workspace = ws,
	})
end

-- Core System Layout Behavior Rules
hl.window_rule({
	name = "fix-xwayland-drags",
	match = { class = "^$", title = "^$", xwayland = true, float = true },
	no_focus = true,
})

-- -- Terminal-specific opacity rules (Active: 0.9, Inactive: 0.5)
-- hl.window_rule({
-- 	name = "terminal-opacity-rules",
-- 	match = { class = "^(kitty|Alacritty|foot|wezterm)$" },
-- 	xray = true,
-- 	opacity = "0.9 override 0.6",
-- })
hl.window_rule({
	name = "vscode",
	match = { class = "^(code)$" },
	opacity = "0.8 0.5",
})
-- Example if your Lua API exposes a rule helper or structured table
hl.window_rule({
	match = { class = "^(firefox|chromium|google-chrome|brave-browser)$" },
	no_blur = true,
	opaque = true,
})

-- Neovim=specific window rules
-- hl.window_rule({
-- 	name = "neovim-opaque",
-- 	match = { title = "^(nvim.*)$" },
-- 	opacity = "1.0 1.0",
-- })

hl.workspace_rule({ workspace = "1", monitor = "eDP-1", persistent = true, default_name = "terminal" })
hl.workspace_rule({ workspace = "2", monitor = "eDP-1", persistent = true, default_name = "browser" })
hl.workspace_rule({ workspace = "3", monitor = "eDP-1", persistent = true, default_name = "code" })
hl.workspace_rule({ workspace = "4", monitor = "eDP-1", persistent = true, default_name = "misc" })

hl.workspace_rule({ workspace = "1", monitor = "eDP-2", persistent = true, default_name = "terminal" })
hl.workspace_rule({ workspace = "2", monitor = "eDP-2", persistent = true, default_name = "browser" })
hl.workspace_rule({ workspace = "3", monitor = "eDP-2", persistent = true, default_name = "code" })
hl.workspace_rule({ workspace = "4", monitor = "eDP-2", persistent = true, default_name = "misc" })
