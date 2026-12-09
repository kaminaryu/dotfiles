-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- save on focus lost
vim.api.nvim_create_autocmd({ "FocusLost", "BufLeave" }, {
  pattern = "*",
  command = "silent! wa",
})

-- save after no input for 1 second
vim.opt.updatetime = 1000
vim.api.nvim_create_autocmd("CursorHold", {
  pattern = "*",
  command = "silent! wa",
})

vim.g.lazyvim_statusline_inlay_hints = false
