return {
    {
        "kylechui/nvim-surround",
        event = "VeryLazy",
        opts = {},
    },

    {
        "windwp/nvim-autopairs",
        event = "InsertEnter",
        opts = {},
    },

    {
        "terrortylor/nvim-comment",
        keys = {
            { "<leader>;;", "<cmd>CommentToggle<cr>", desc = "Toggle comment", mode = "n" },
            { "<leader>;;", ":'<,'>CommentToggle<cr>", desc = "Toggle comment", mode = "v" },
        },
        dependencies = {
            {
                "JoosepAlviste/nvim-ts-context-commentstring",
                opts = {
                    enable_autocmd = false,
                },
            },
        },
        config = function()
            require('nvim_comment').setup({
                hook = function()
                    if vim.bo.filetype == "vue" then
                        require("ts_context_commentstring.internal")
                            .update_commentstring()
                    end
                end,
            })
        end,
        opts = {},
    },

    -- {
    --     "yuki-yano/hop.nvim",
    --     keys = {
    --         { "<leader>jj", "<cmd>HopChar1<cr>", desc = "Hop to character" },
    --     },
    --     opts = {},
    -- },

    {
        "windwp/nvim-ts-autotag",
        opts = {
            opts = {
                enable_close = true,
                enable_rename = true,
                enable_close_on_slash = true,
            },
        },
    },
}
