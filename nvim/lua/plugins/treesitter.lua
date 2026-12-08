return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = 'master',
        lazy = false,
        build = ":TSUpdate",
        config = function()
            require("nvim-treesitter.configs").setup({
                ensure_installed = {
                    "bash",
                    "dockerfile",
                    "haskell",
                    "json",
                    "lua",
                    "markdown",
                    "markdown_inline",
                    "python",
                    "toml",
                    "vim",
                    "vue",
                    "html",
                    "vimdoc",
                    "yaml",
                },
                auto_install = false,
                highlight = {
                    enable = true,
                    -- VimTeX's syntax powers its math/comment context checks.
                    disable = { "latex" },
                },
            })
        end,
    }
}
