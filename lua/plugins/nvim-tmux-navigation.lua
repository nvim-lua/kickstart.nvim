-- <C-j>/<C-k> are left out: config/keymaps.lua maps them to :cnext/:cprev,
-- which already won over this plugin before it was lazy-loaded.
return {
	'alexghergh/nvim-tmux-navigation',
	keys = {
		{ "<C-h>",     function() require('nvim-tmux-navigation').NvimTmuxNavigateLeft() end,       desc = "Tmux/window left" },
		{ "<C-l>",     function() require('nvim-tmux-navigation').NvimTmuxNavigateRight() end,      desc = "Tmux/window right" },
		{ "<C-\\>",    function() require('nvim-tmux-navigation').NvimTmuxNavigateLastActive() end, desc = "Tmux/window last active" },
		{ "<C-Space>", function() require('nvim-tmux-navigation').NvimTmuxNavigateNext() end,       desc = "Tmux/window next" },
	},
	opts = {
		disable_when_zoomed = true, -- defaults to false
	},
}
