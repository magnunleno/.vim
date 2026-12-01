-- Custom leaders
vim.g.mapleader = ","
vim.g.maplocalleader = "\\"

-- Basic options
require("config.options")

-- Plugins
require("config.lazy")
vim.env['PLUGINS'] = vim.fn.stdpath('config') .. '/lua/config/plugins/'

-- Mappings
vim.env['MAPPING'] = vim.fn.stdpath('config') .. '/lua/config/mappings.lua'
require("config.mappings")

-- Commands
vim.env['COMMANDS'] = vim.fn.stdpath('config') .. '/lua/config/commands.lua'
require("config.commands")

-- Autocmd
vim.env['AUTOCMDS'] = vim.fn.stdpath('config') .. '/lua/config/autocmd.lua'
require("config.autocmd")
