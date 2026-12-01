return {
	{
		'nvim-treesitter/nvim-treesitter',
		branch = 'main',
		build = ':TSUpdate',
		lazy = false,
		config = function ()
			-- TODO: Check custom setup
			local treesitter = require('nvim-treesitter')

			local parsers = {
				'angular',
				'bash',
				'css',
				'csv',
				'diff',
				'dockerfile',
				'git_config',
				'git_rebase',
				'gitattributes',
				'gitcommit',
				'gitignore',
				'html',
				'hurl',
				'ini',
				'javascript',
				'jinja',
				'jinja_inline',
				'json',
				'lua',
				'markdown',
				'markdown_inline',
				'python',
				'query',
				'regex',
				'scss',
				'sql',
				'toml',
				'tsx',
				'typescript',
				'vim',
				'vimdoc',
				'vue',
				'xml',
				'yaml'
			}

			treesitter.install(parsers)

			vim.api.nvim_create_autocmd('FileType', {
				callback = function (event)
					pcall(vim.treesitter.start, event.buf)
				end
			})
		end
	},
}
