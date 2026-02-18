local opts = { noremap = true, silent = true }

local term_opts = { silent = true }

local keymap = vim.api.nvim_set_keymap


--Remap space as leader key
keymap("", "<Space>", "<Nop>", opts)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

--navigation between splits , only works with files though, not on explorer
--remove the C-w
keymap('n', '<C-h>', '<C-w>h', opts)
keymap('n', '<C-j>', '<C-w>j', opts)
keymap('n', '<C-k>', '<C-w>k', opts)
keymap('n', '<C-l>', '<C-w>l', opts)

-- Terminal --
-- Better terminal navigation
keymap("t", "<C-h>", "<C-\\><C-N><C-w>h", term_opts)
keymap("t", "<C-j>", "<C-\\><C-N><C-w>j", term_opts)
keymap("t", "<C-k>", "<C-\\><C-N><C-w>k", term_opts)
keymap("t", "<C-l>", "<C-\\><C-N><C-w>l", term_opts)
keymap("t", "<esc>", "<C-\\><C-N>", term_opts)

--open explorer , close
keymap('n', '<leader>e' ,':Ex <cr>', opts)
--vertical split with explorer
keymap('n', '<leader>v' ,':Vex! <cr>', opts)
-- horizotal split with explorer
keymap('n', '<leader>h' ,':Hex <cr>', opts)

--open terminal, doesn't close
keymap('n', '<leader>t' ,':15split | terminal <cr> ', opts)
--keymap('n', '<leader>t' ,':15split | terminal <cr> <C-w>J :resize 15 <cr>', opts)
-- not case sensitive!!! j == J

-- Resize with arrows
keymap("n", "<C-Up>", ":resize -2<CR>", opts)
keymap("n", "<C-Down>", ":resize +2<CR>", opts)
keymap("n", "<C-Left>", ":vertical resize -2<CR>", opts)
keymap("n", "<C-Right>", ":vertical resize +2<CR>", opts)

-- Move text up and down , does it once
keymap("v", "<A-j>", ":m .+1<CR>==", opts)
keymap("v", "<A-k>", ":m .-2<CR>==", opts)
keymap("v", "p", '"_dP', opts) --yanks are no more replaced when pasting

-- doulbe quote text
-- q : quote between brackets
-- n : naked xD dede
keymap('n' , '<A-q>', 'ci)""<esc>hp', opts)

keymap('v' , '<A-q>','c""<esc>hp', opts)
--keymap('n' , '<A-n>', 'ci"<esc>2lP2h2x', opts)

-- Visual Block --
-- Move text up and down
--keymap("x", "J", ":move '>+1<CR>gv-gv", opts)
--keymap("x", "K", ":move '<-2<CR>gv-gv", opts)
keymap("x", "<A-j>", ":move '>+1<CR>gv-gv", opts)
keymap("x", "<A-k>", ":move '<-2<CR>gv-gv", opts)

--insert before line block mode ??
