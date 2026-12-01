return {
	"greggh/claude-code.nvim",
	enabled = true,
	cmd = { "ClaudeCode", "ClaudeCodeContinue", "ClaudeCodeResume", "ClaudeCodeVerbose" },
	-- stubs only: setup() below replaces them with the plugin's own mappings on load
	keys = {
		{ "<C-,>",      "<cmd>ClaudeCode<cr>",         mode = { "n", "t" }, desc = "Claude Code" },
		{ "<leader>cC", "<cmd>ClaudeCodeContinue<cr>", desc = "Claude Code (continue)" },
		{ "<leader>cV", "<cmd>ClaudeCodeVerbose<cr>",  desc = "Claude Code (verbose)" },
	},
	dependencies = {
		"nvim-lua/plenary.nvim", -- Required for git operations
	},
	config = function()
		require("claude-code").setup({
			window = {
				split_ratio = 0.3,  -- Percentage of screen for the terminal window (height for horizontal, width for vertical splits)
				position = "vertical", -- Position of the window: "botright", "topleft", "vertical", "float", etc.
				enter_insert = true, -- Whether to enter insert mode when opening Claude Code
				hide_numbers = true, -- Hide line numbers in the terminal window
				hide_signcolumn = true, -- Hide the sign column in the terminal window

				-- Floating window configuration (only applies when position = "float")
				float = {
					width = "90%", -- Take up 90% of the editor width
					height = "90%", -- Take up 90% of the editor height
					row = "center", -- Center vertically
					col = "center", -- Center horizontally
					relative = "editor",
					border = "double", -- Use double border style
				},
			},
			-- File refresh settings
			refresh = {
				enable = true,         -- Enable file change detection
				updatetime = 100,      -- updatetime when Claude Code is active (milliseconds)
				timer_interval = 1000, -- How often to check for file changes (milliseconds)
				show_notifications = true, -- Show notification when files are reloaded
			},
			-- Git project settings
			git = {
				use_git_root = true, -- Set CWD to git root when opening Claude Code (if in git project)
			},
			-- Shell-specific settings
			shell = {
				separator = '&&', -- Command separator used in shell commands
				pushd_cmd = 'pushd', -- Command to push directory onto stack (e.g., 'pushd' for bash/zsh, 'enter' for nushell)
				popd_cmd = 'popd', -- Command to pop directory from stack (e.g., 'popd' for bash/zsh, 'exit' for nushell)
			},
			-- Command settings
			command = "claude", -- Command used to launch Claude Code
			-- Command variants
			command_variants = {
				-- Conversation management
				continue = "--continue", -- Resume the most recent conversation
				resume = "--resume", -- Display an interactive conversation picker

				-- Output options
				verbose = "--verbose", -- Enable verbose logging with full turn-by-turn output
			},
			-- Keymaps
			keymaps = {
				toggle = {
					normal = "<C-,>",    -- Normal mode keymap for toggling Claude Code, false to disable
					terminal = "<C-,>",  -- Terminal mode keymap for toggling Claude Code, false to disable
					variants = {
						continue = "<leader>cC", -- Normal mode keymap for Claude Code with continue flag
						verbose = "<leader>cV", -- Normal mode keymap for Claude Code with verbose flag
					},
				},
				window_navigation = true, -- Enable window navigation keymaps (<C-h/j/k/l>)
				scrolling = true,     -- Enable scrolling keymaps (<C-f/b>) for page up/down
			}
		})
	end
}
