-- This file configures treesitter and lspconfig for Godot development
return {
    -- 1. Ensure treesitter handles gdscript syntax highlighting
    {
        "nvim-treesitter/nvim-treesitter",
        opts = function(_, opts)
            if type(opts.ensure_installed) == "table" then
                table.insert(opts.ensure_installed, "gdscript")
            end
        end,
    },

    -- 2. Enable the native godot language server
    {
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                gdscript = {},
            },
        },
    },
}
