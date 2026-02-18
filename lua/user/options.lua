-- :help options for description

vim.opt.guicursor = "a:block-blinkwait175-blinkoff150-blinkon175"
vim.api.nvim_set_hl(0, "Visual", { fg = "NONE", bg = "Yellow", force = true })
vim.opt.number = true
vim.opt.numberwidth = 3

vim.opt.cursorline = true
-- vim.opt.cursorcolumn = true

vim.opt.tabstop = 4
vim.opt.expandtab = true
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4

vim.opt.showtabline = 2 -- show tabs

vim.opt.mouse = "a" -- enable mouse for all mode

vim.opt.ignorecase = true -- ignore case for search

vim.opt.clipboard = "unnamedplus"

vim.opt.splitbelow = true -- all split default below
vim.opt.splitright = true -- all split default right

vim.opt.autoindent = true
vim.opt.smartindent = true

vim.opt.signcolumn = "no"

vim.opt.termguicolors = true
