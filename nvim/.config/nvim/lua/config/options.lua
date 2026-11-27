vim.g.mapleader = " "
vim.g.maplocalleader = " "

local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"
opt.cursorline = true
opt.termguicolors = true
opt.wrap = false
opt.scrolloff = 8
opt.sidescrolloff = 8

opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.autoindent = true

opt.ignorecase = true
opt.smartcase = true

opt.splitright = true
opt.splitbelow = true

opt.updatetime = 250
opt.timeoutlen = 400
opt.clipboard = "unnamedplus"

opt.cmdheight = 1
-- opt.confirm = true  -- deshabilitado: esta build de Neovim rechaza el valor booleano; reactivar tras cambiar la API de opciones
-- opt.fillchars = { hdiv = "━", wdiv = "━", diff = "◌" }  -- deshabilitado: esta build de Neovim rechaza esa tabla; reactivar tras cambiar la API de opciones
