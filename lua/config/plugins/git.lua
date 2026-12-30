return {
	{ -- Adds Git information in sign column
		'lewis6991/gitsigns.nvim',
		opts = {
			-- signs = {
			-- 	add          = { text = '+' },
			-- 	change       = { text = '~' },
			-- 	delete       = { text = '-' },
			-- 	topdelete    = { text = '‾' },
			-- 	changedelete = { text = '~' },
			-- 	untracked    = { text = '┆' },
			-- },
			on_attach = function(bufnr)
				-- TODO: check custom settings
				local gs = package.loaded.gitsigns
				local map = function(mode, l, r, desc)
					vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
				end

				map('n', ']h', function()
					if vim.wo.diff then
						vim.cmd.normal({']c', bang = true})
					else
						gs.nav_hunk('next')
					end
				end)

				map('n', '[h', function()
					if vim.wo.diff then
						vim.cmd.normal({'[c', bang = true})
					else
						gs.nav_hunk('prev')
					end
				end)
				map('n', '<leader>hs', gs.stage_hunk)
				map('n', '<leader>hr', gs.reset_hunk)
				map('n', '<leader>ph', gs.preview_hunk)
				map('n', '<leader>pi', gs.preview_hunk_inline)
			end,
		},
	},

	{ -- Git integration
		'tpope/vim-fugitive',
		keys = {
			{ '<leader>gs', '<cmd>Git<CR>', desc = 'Open Git Status (Fugitive)' },
		},
	},

	{ -- NeoGit: Just like Fugitive, but better?
		"NeogitOrg/neogit",
		lazy = true,
		dependencies = {
			-- Only one of these is needed.
			"sindrets/diffview.nvim",        -- optional
			-- For a custom log pager
			"m00qek/baleia.nvim",            -- optional
			-- Only one of these is needed.
			"nvim-telescope/telescope.nvim", -- optional
		},
		cmd = "Neogit",
		keys = {
			{ "<leader>gg", "<cmd>Neogit kind=tab<cr>", desc = "Show Neogit UI" }
		},
		config = function ()
			require('neogit').setup({
				disable_hint = true,
				disable_context_highlighting = true,
				disable_signs = true,
				graph_style = 'ascii'
			})
			local git = require('neogit.lib.git')
			git.submodule.list = function ()
				return {}
			end
		end
	}
}
