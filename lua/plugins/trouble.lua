return {
	"folke/trouble.nvim",
	cmd = "Trouble",
	lazy = true,
	dependencies = {
		"nvim-tree/nvim-web-devicons",
	},
	-- trouble v3: `modes` replaces the old flat `mode`, window geometry moved
	-- under `win`, and `use_diagnostic_signs` is gone (v3 reuses the signs from
	-- `vim.diagnostic.config` directly).
	opts = {
		auto_jump = false,
		win = {
			position = "bottom",
			size = { height = 15 },
		},
		modes = {
			diagnostics = {
				mode = "diagnostics",
				filter = {},
			},
		},
	},
}
