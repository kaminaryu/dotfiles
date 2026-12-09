return {
  {
    "pocco81/auto-save.nvim",
    config = function()
      require("auto-save").setup({
        enabled = false,
        execution_message = {
          message = function()
            return ""
          end,
        },
        trigger_events = { "InsertLeave", "TextChanged" },
        condition = function(buf)
          local fn = vim.fn
          return fn.getbufvar(buf, "&modifiable") == 1 and fn.bufname(buf) ~= ""
        end,
      })
    end,
  },
}
