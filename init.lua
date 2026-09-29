require('plugins.fzf')
require('plugins.lspconfig')
require('plugins.colorscheme')
require('plugins.statusline')
-- opts
local opt = vim.opt

opt.number = true
opt.relativenumber = true

opt.cursorline = true
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.autoindent = true
opt.showmatch = true

opt.incsearch = true
opt.hlsearch = true
opt.ignorecase = true
opt.smartcase = true
