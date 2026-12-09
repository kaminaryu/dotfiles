return {
  {
    "akinsho/flutter-tools.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "stevearc/dressing.nvim",
    },
    config = function()
      require("flutter-tools").setup({
        lsp = {
            -- on_attach = function(_, bufnr)
            --     vim.schedule(function()
            --         vim.lsp.inlay_hint.enable(false)
            --     end)
            -- end,
        },
        debugger = {
            enabled = false,
        },
      })
    end,
  },
}
