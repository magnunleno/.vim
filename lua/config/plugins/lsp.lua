return {
	{
		'mason-org/mason.nvim',
		cmd = 'Mason',
		opts = {
			ui = { border = 'rounded' },
		}
	},

	{
		'mason-org/mason-lspconfig.nvim',
		dependencies = { 'mason-org/mason.nvim', 'neovim/nvim-lspconfig' },
		opts = {
			ensure_installed = {
				-- 'basedpyright',
				'vtsls',
				'vue_ls',
				'pyright',
				'ruff',
				'lua_ls',
				'html',
				'cssls',
				'jsonls',
				'eslint',
				'angularls',
				'sqlls'
			},
			automatic_enable = false
		},
		config = function (_, opts)
			require('mason-lspconfig').setup(opts)
			require('config.lsp')
		end
	},

	{
		'WhoIsSethDaniel/mason-tool-installer.nvim',
		dependencies = { 'mason-org/mason.nvim' },
		opts = {
			ensure_installed = {
				'black',
				'isort',
				'prettierd',
				'stylua',
				'sqlfluff',
				'debugpy'
			},
			run_on_start = true,
			start_delay = 2000,
			debounce_hours = 24
		}
	},

	{
		'neovim/nvim-lspconfig',
		lazy = true
	},

	{
		'j-hui/fidget.nvim',
		event = 'LspAttach',
		opts = {
			notification = {
				window = {
					winblend = 0
				}
			}
		}
	},

	{
		'ray-x/lsp_signature.nvim',
		event = 'LspAttach',
		opts = {
			bind = true,
			hint_enable = false,
			floating_window = false,
			toggle_key = '<C-k>'
		}
	}
}
