vim.opt.termguicolors = true
vim.cmd.colorscheme("habamax")

vim.opt.cursorline = true
vim.opt.wrap = false
vim.opt.scrolloff = 10 -- always keep 10 lines above/below of cursor
vim.opt.sidescrolloff = 10 -- always keep 10 columns left/right of cursor

vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.autoindent = true

vim.opt.ignorecase = true -- case insensitive search
vim.opt.smartcase = true -- case sensitive if uppercase in string
vim.opt.hlsearch = false -- no highlight after search? Search highlight often annoy me

vim.opt.colorcolumn = "100"
vim.opt.showmatch = true -- highlights matching brackets

vim.opt.undodir = vim.fn.expand("~/.vim/undodir")
vim.opt.backup = false
vim.opt.writebackup = false
vim.opt.swapfile = false

vim.opt.errorbells = false
vim.opt.backspace = "indent,eol,start"
vim.opt.mouse = "a" -- allows resizing panes

vim.opt.foldmethod = "expr"
vim.opt.foldlevel = 99


--- Plugins
vim.pack.add({
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/nvim-telescope/telescope.nvim",
})

vim.cmd("packadd " .. "plenary.nvim")
vim.cmd("packadd " .. "telescope.nvim")


--- Keybindings
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local telescope = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', telescope.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', telescope.live_grep, { desc = 'Telescope live grep' })
