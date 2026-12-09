-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local opts = { noremap = true, silent = true }

-- Window navigation (Ctrl + h/j/k/l)
vim.keymap.set("n", "<C-Up>", "<C-w>k", opts)
vim.keymap.set("n", "<C-Right>", "<C-w>l", opts)
vim.keymap.set("n", "<C-Down>", "<C-w>j", opts)
vim.keymap.set("n", "<C-Left>", "<C-w>h", opts)

-- Window resizing
vim.keymap.set("n", "<C-k>", ":resize -2<CR>", opts)
vim.keymap.set("n", "<C-j>", ":resize +2<CR>", opts)
vim.keymap.set("n", "<C-h>", ":vertical resize -2<CR>", opts)
vim.keymap.set("n", "<C-l>", ":vertical resize +2<CR>", opts)

-- Move current line or selection up/down with Ctrl + Alt + j/k
vim.keymap.set("n", "<A-Up>",   ":m .-2<CR>==", opts)
vim.keymap.set("n", "<A-Down>", ":m .+1<CR>==", opts)
vim.keymap.set("v", "<A-Up>",   ":m '<-2<CR>gv=gv", opts)
vim.keymap.set("v", "<A-Down>", ":m '>+1<CR>gv=gv", opts)

-- Multiline editing
-- vim.keymap.set("n", "<C-A-Up>", ":m .-2<CR>==", opts)
-- vim.keymap.set("n", "<C-A-Down>", ":m .+1<CR>==", opts)
-- vim.keymap.set("v", "<C-A-Up>", ":m '<-2<CR>gv=gv", opts)
-- vim.keymap.set("v", "<C-A-Down>", ":m '>+1<CR>gv=gv", opts)

-- Buffer navigation
vim.keymap.set("n", "<leader>bn", ":bnext<CR>", opts)
vim.keymap.set("n", "<leader>bp", ":bprevious<CR>", opts)
vim.keymap.set("n", "<leader>bd", ":bdelete<CR>", opts)

-- Change buffers 
vim.keymap.set("n", "<S-Right>", ":bnext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<S-Left>",  ":bprevious<CR>", { desc = "Previous buffer" })
vim.keymap.set("n", "<S-BS>", ":bdelete<CR>", { desc = "Delete buffer" })

vim.keymap.set("n", "<leader>pl" , ":LiveServerStart<CR>" , { desc = "Start Live Server" })


-- man fuck this button
vim.keymap.set("n", "<C-z>", "", opts)

-- inlay hints
vim.keymap.set('n', '<leader>ih', function()
  vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, { desc = "Toggle inlay hints" })

-- vim.keymap.set("n", "<leader>pln" , ":LiveServerStop<CR>" , { desc = "Stop Live Server" })

-- vim.keymap.set("n", "<S-Right>", "<S-l>", opts)
--split windows
-- vim.keymap.set("n", "<leader>vps", ":vsp<CR>", opts)
-- Toggle Nvim Tree
