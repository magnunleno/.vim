local capabilities = require('blink.cmp').get_lsp_capabilities()
local vue_language_server_path = vim.fn.expand('$MASON')
  .. '/packages/vue-language-server/node_modules/@vue/language-server'

local default_config = {
	capabilities = capabilities
}

vim.lsp.config('*', default_config)

local function on_lsp_attach (event)
	local client = vim.lsp.get_client_by_id(event.data.client_id)

	if not client then
		return
	end

	local buffer = event.buf

	local function map (mode, lhs, rhs, desc)
		vim.keymap.set(mode, lhs, rhs, {
			buffer = buffer,
			desc = desc
		})
	end

	map('n', 'gd', vim.lsp.buf.definition, 'Ir para definição')
	map('n', 'gD', vim.lsp.buf.declaration, 'Ir para declaração')
	map('n', 'gr', vim.lsp.buf.references, 'Listar referências')
	map('n', 'gi', vim.lsp.buf.implementation, 'Ir para implementação')
	map('n', 'gy', vim.lsp.buf.type_definition, 'Ir para definição de tipo')
	map('n', 'K', vim.lsp.buf.hover, 'Documentação')
	map('n', '<leader>rn', vim.lsp.buf.rename, 'Renomear símbolo')
	map({ 'n', 'v' }, '<leader>ca', vim.lsp.buf.code_action, 'Ações de código')
	map('n', '<leader>wa', vim.lsp.buf.add_workspace_folder, 'Adicionar workspace')
	map('n', '<leader>wr', vim.lsp.buf.remove_workspace_folder, 'Remover workspace')

	if client:supports_method('textDocument/inlayHint') then
		map('n', '<leader>uh', function ()
			local enabled = vim.lsp.inlay_hint.is_enabled({
				bufnr = buffer
			})

			vim.lsp.inlay_hint.enable(not enabled, {
				bufnr = buffer
			})
		end, 'Alternar inlay hints')
	end
end

vim.api.nvim_create_autocmd('LspAttach', {
	group = vim.api.nvim_create_augroup('UserLspConfig', {
		clear = true
	}),
	callback = on_lsp_attach
})

vim.lsp.config('lua_ls', {
	settings = {
		Lua = {
			runtime = {
				version = 'LuaJIT'
			},
			diagnostics = {
				globals = {
					'vim'
				}
			},
			workspace = {
				checkThirdParty = false,
				library = {
					vim.env.VIMRUNTIME
				}
			},
			telemetry = {
				enable = false
			}
		}
	}
})

vim.lsp.config('pyright', {
  settings = {
    pyright = {
      disableOrganizeImports = true
    },
    python = {
      analysis = {
        autoImportCompletions = true,
        autoSearchPaths = true,
        diagnosticMode = 'openFilesOnly',
        typeCheckingMode = 'standard',
        useLibraryCodeForTypes = true
      }
    }
  }
})

vim.lsp.config('ruff', {
	init_options = {
		settings = {
			organizeImports = true,
			fixAll = true,
			lint = {
				ignore = {
					'UP009',
					'RUF012',
					'UP045',
				}
			}
		}
	}
})

vim.lsp.config('ts_ls', {
	filetypes = {
		'javascript',
		'javascriptreact',
		'typescript',
		'typescriptreact'
	},
	single_file_support = false
})

-- vim.lsp.config('volar', {
-- 	filetypes = {
-- 		'vue'
-- 	},
-- 	init_options = {
-- 		vue = {
-- 			hybridMode = false
-- 		}
-- 	}
-- })

vim.lsp.config('angularls', {
	filetypes = {
		'typescript',
		'html',
		'typescriptreact',
	},
	root_markers = {
		'angular.json',
		'.git'
	}
})

vim.lsp.config('eslint', {
	settings = {
		workingDirectories = {
			mode = 'auto'
		}
	}
})

vim.lsp.config('sqlls', {
	filetypes = {
		'sql'
	}
})

vim.lsp.enable({
	'vtsls',
	'vue_ls',
	'lua_ls',
	-- 'basedpyright',
	'pyright',
	'ruff',
	'html',
	'cssls',
	'jsonls',
	'eslint',
	'angularls',
	'sqlls'
})

vim.diagnostic.config({
  virtual_text = false,

  virtual_lines = false,

  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = '✘',
      [vim.diagnostic.severity.WARN] = '▲',
      [vim.diagnostic.severity.INFO] = '●',
      [vim.diagnostic.severity.HINT] = '◆'
    }
  },

  underline = true,

  update_in_insert = false,

  severity_sort = true,

  float = {
    border = 'rounded',
    source = 'if_many',
    header = ' Diagnostics ',
    prefix = '● ',
    focusable = true,
    max_width = 85,
    max_height = 20
  }
})

-- vim.diagnostic.config({
--   virtual_lines = {
--     current_line = true
--   }
-- })

vim.lsp.config('vtsls', {
  settings = {
    vtsls = {
      tsserver = {
        globalPlugins = {
          {
            name = '@vue/typescript-plugin',
            location = vue_language_server_path,
            languages = { 'vue' },
            configNamespace = 'typescript'
          }
        }
      }
    }
  },

  filetypes = {
    'javascript',
    'javascriptreact',
    'typescript',
    'typescriptreact',
    'vue'
  }
})

vim.lsp.config('vue_ls', {})
