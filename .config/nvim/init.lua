--vim.cmd('syntax on')

vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4

vim.opt.swapfile = false
vim.opt.backup = false

vim.opt.clipboard = 'unnamedplus'

vim.opt.guicursor = ""

vim.opt.background = 'dark'
vim.opt.termguicolors = true

vim.opt.list = true
vim.opt.listchars = { trail = '.', tab = '>-', nbsp = "_"}

vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.cmd.colorscheme("quiet")
