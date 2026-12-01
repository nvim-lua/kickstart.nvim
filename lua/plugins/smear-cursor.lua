-- Animated cursor trail drawn with text -- for terminals without graphical
-- cursor animation (i.e. not Neovide / Kitty, which do this themselves).
return {
	"sphamba/smear-cursor.nvim",
	event = "VeryLazy",
	enabled = false,
	opts = {
		-- default true, but the trail fights nvim-cmp's popup redraws in insert mode
		smear_insert_mode = false,
		smear_between_buffers = true,
		smear_between_neighbor_lines = true,
		scroll_buffer_space = true,
		-- needs a font with Legacy Computing symbols (U+1FB00..); the default
		-- half-block rendering works with any Nerd Font
		legacy_computing_symbols_support = false,
	},
}
