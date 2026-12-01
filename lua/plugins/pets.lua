-- This one keeps the PNG pets where the terminal can show them (kitty here)
-- and falls back to ASCII everywhere else, so the same config works in both
-- terminals. `:Pets sprites` downloads the art; in kitty + tmux it also needs
-- `set -g allow-passthrough all` and `set -g focus-events on` in tmux.conf --
-- `on` stops forwarding once the pane is off screen, which leaves the last
-- frame of sprites burned over whatever you switched to.
--
-- The pets animate for ordinary editing on their own; when an AI agent's
-- terminal is open they additionally pace while it works and celebrate when it
-- finishes.
--
-- Loaded on VeryLazy so the saved herd is restored on startup: restoring runs
-- in setup(), which a `cmd = "Pets"`-only spec would defer until the next
-- :Pets command. The command and the <leader>P keys still work as before.
return {
	"u3ih/pets.nvim",
	event = "VeryLazy",
	cmd = "Pets",
	enabled = true,
	keys = {
		{ "<leader>Pn", "<cmd>Pets add<cr>",            desc = "New pet (random)" },
		{ "<leader>Pc", "<cmd>Pets pick<cr>",           desc = "New pet (choose species)" },
		{ "<leader>Pl", "<cmd>Pets list<cr>",           desc = "List pets" },
		{ "<leader>Pk", "<cmd>Pets release<cr>",        desc = "Release a pet into the wild" },
		{ "<leader>PK", "<cmd>Pets clear<cr>",          desc = "Release the whole herd" },
		{ "<leader>Pp", "<cmd>Pets pause<cr>",          desc = "Toggle pause" },
		{ "<leader>Ph", "<cmd>Pets hide<cr>",           desc = "Toggle hide" },
		{ "<leader>Ps", "<cmd>Pets sleep<cr>",          desc = "Toggle sleep (do not disturb)" },
		{ "<leader>PS", "<cmd>Pets sprites status<cr>", desc = "Sprite pack status" },
	},
	opts = {
		-- 'auto': PNG sprites in kitty, ASCII in Alacritty.
		backend = "auto",
		max_pets = 6,
		canvas = {
			-- laststatus = 0 here, so the strip only has to clear the cmdline.
			width = 0.35,
			anchor = "SE",
		},
		moods = { enabled = true },
		-- Agent reactions are terminal-name based, so <C-,> (claude-code.nvim),
		-- sidekick and any other agent CLI all drive the same animations.
		agents = { enabled = true },
		persist = true,
	},
}
