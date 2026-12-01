return {
	{
		'saghen/blink.cmp',
		version = '1.*',
		event = 'InsertEnter',
		dependencies = {
			'rafamadriz/friendly-snippets'
		},
		opts = {
			keymap = {
				preset = 'default'
			},

			appearance = {
				nerd_font_variant = 'mono'
			},

			completion = {
				documentation = {
					auto_show = true,
					auto_show_delay_ms = 300
				},

				menu = {
					border = 'rounded',
					max_height = 120,
				},

				list = {
					selection = {
						preselect = false,
						auto_insert = true
					}
				}
			},

			cmdline = {
				completion = {
					list = {
						selection = {
							preselect = false,
							auto_insert = true
						}
					}
				}
			},

			signature = {
				enabled = true,
				window = {
					border = 'rounded'
				}
			},

			sources = {
				default = {
					'lsp',
					'path',
					'snippets',
					'buffer'
				}
			},

			fuzzy = {
				implementation = 'prefer_rust_with_warning'
			}
		},
		opts_extend = {
			'sources.default'
		}
	}
}
