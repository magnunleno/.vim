return {
	{
		'folke/tokyonight.nvim',
		lazy = false,
		-- priority = 1000,
		opts = {
			style = 'night',
			transparent = false,
			styles = {
				comments = { italic = true },
				keywords = { italic = true },
			}
		},
		-- config = function()
		-- 	require('tokyonight').setup(opts)
		-- 	vim.cmd([[colorscheme tokyonight]])
		-- end,
	},

	{
		"catppuccin/nvim",
		lazy =  false,
		name = "catppuccin",
		priority = 1000,
			-- config = function()
			-- 	vim.cmd([[colorscheme catppuccin-mocha]])
			-- end,
	},

	{
		'rebelot/kanagawa.nvim',
		lazy = false,
		priority = 1000,

		opts = {
			theme = 'wave',
			-- undercurl = true,
			-- commentStyle = { italic = true },
			-- keywordStyle = { italic = true},
			-- statementStyle = { bold = true },
			-- background = { dark = 'wave', light = 'lotus' },
			overrides = function (colors)
				return {
					-- Blink.cmp: integrar o menu ao fundo das janelas flutuantes
					BlinkCmpMenu = { link = 'NormalFloat' },
					BlinkCmpMenuBorder = { link = 'FloatBorder' },

					-- Noice.nvim: remover o fundo da borda (glow)
					NoiceCmdlinePopupBorder = { fg = colors.palette.crystalBlue, bg = 'NONE' }
				}
			end
		},

		config = function (_, opts)
			require('kanagawa').setup(opts)
			vim.cmd.colorscheme('kanagawa')
		end
	},

	{ 'rose-pine/neovim' },

	-- { 'navarasu/onedark.nvim' },

	{ 'sainnhe/gruvbox-material' },

	-- { 'olimorris/onedarkpro.nvim' },

	-- { 'shaunsingh/nord.nvim' },

	{ 'Mofiqul/dracula.nvim' },

	{ 'marko-cerovac/material.nvim' },

	{ 'sainnhe/sonokai' },

	{ 'AlexvZyl/nordic.nvim' },

	{ 'tiagovla/tokyodark.nvim' },

	{ 'EdenEast/nightfox.nvim' },

	{ 'bluz71/vim-moonfly-colors' },

	{ 'wtfox/jellybeans.nvim' },

	{ 'loctvl842/monokai-pro.nvim' },
}
