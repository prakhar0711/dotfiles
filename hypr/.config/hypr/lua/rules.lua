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

hl.window_rule({
	match = { class = "^(firefox|chromium|google-chrome|brave-browser|brave-origin)$" },
	-- no_blur = true,
	opaque = true,
})

hl.workspace_rule({ workspace = "1", monitor = "eDP-1", persistent = true, default_name = "terminal" })
hl.workspace_rule({ workspace = "2", monitor = "eDP-1", persistent = true, default_name = "browser" })
hl.workspace_rule({ workspace = "3", monitor = "eDP-1", persistent = true, default_name = "code" })
hl.workspace_rule({ workspace = "4", monitor = "eDP-1", persistent = true, default_name = "misc" })

hl.workspace_rule({ workspace = "1", monitor = "eDP-2", persistent = true, default_name = "terminal" })
hl.workspace_rule({ workspace = "2", monitor = "eDP-2", persistent = true, default_name = "browser" })
hl.workspace_rule({ workspace = "3", monitor = "eDP-2", persistent = true, default_name = "code" })
hl.workspace_rule({ workspace = "4", monitor = "eDP-2", persistent = true, default_name = "misc" })
