return {
  'akinsho/flutter-tools.nvim',
  dependencies = { 'nvim-lua/plenary.nvim' },
  config = function()
    require('flutter-tools').setup {
      lsp = {
        color = {
          enabled = true,        -- enables color preview
          background = false,     -- highlight background with the color
          virtual_text = true,   -- show ■ next to the color
          virtual_text_str = "■",
        },
      },
    }
  end
}
