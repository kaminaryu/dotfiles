-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

vim.g.autoformat = false

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.clipboard = "unnamedplus"

vim.opt.autoindent = false
vim.opt.smartindent = false
vim.opt.cindent = false

-- Custom leader shortkey to toggle autosave
vim.keymap.set("n", "<leader>ta", function()
  require("auto-save").toggle()
end, { desc = "Toggle AutoSave" })

vim.api.nvim_create_autocmd("FileType", {
  pattern = "dart",
  callback = function()
    vim.opt_local.tabstop = 2
    vim.opt_local.shiftwidth = 2
    vim.opt_local.expandtab = true
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "gdscript",
  callback = function()
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
    vim.opt_local.expandtab = false
  end,
})
