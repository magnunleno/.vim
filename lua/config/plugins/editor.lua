return {
	{ -- Help us to deal with surrounding delimiters
		"kylechui/nvim-surround",
		version = "^4.0.0",
		event = "VeryLazy",
		keys = {
			{ 's', 'S', mode = 'v', remap = true, desc = 'Surround plugin' }
		}
	},

	{ -- Automatically closes HTML tags and helps changing tags
		'windwp/nvim-ts-autotag',
		event = 'InsertEnter',
		opts = {
			opts = { enable_close = true, enable_rename = true, enable_close_on_slash = true }
		}
	},

	{ -- Toggles comments
		'numToStr/Comment.nvim',
		event = 'VeryLazy',
		opts = {}
	},

	{ -- Automatically adds closing pairs
		'jiangmiao/auto-pairs',
		config = function()
			vim.g.AutoPairsFlyMode = 1
			-- vim.g.AutoPairsMapBS = 1
			-- vim.g.AutoPairsMapCR = 1
			-- vim.g.AutoPairsMapSpace = 1
		end,
	},

	{ -- Better way to close buffers
		-- replacing 'vim-scripts/bufkill.vim'?
		'ojroques/nvim-bufdel',
		config = function()
			require('bufdel').setup({
				quit = false,
			})
			vim.api.nvim_create_user_command(
				'BD',
				function (opts) vim.cmd('BufDel' .. (opts.bang and '!' or '')) end,
				{ bang = true }
			)
			vim.keymap.set('n', '<leader><BS>', '<cmd>BufDel<CR>', { desc = 'Delete buffer' })
		end,
	},

	{ -- Opens file on the line we last edited
		'farmergreg/vim-lastplace'
	},

	{ -- highlight interesting words
		'lfv89/vim-interestingwords',
		event = 'VeryLazy',
		init = function ()
			vim.g.interestingWordsGUIColors = {
				'#364B68', '#455A42', '#665B3D', '#68454B', '#554765', '#36565B'
			}
		end
	}
}
