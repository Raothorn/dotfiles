local vue_language_server_path = vim.fn.stdpath("data")
    .. "/mason/packages/vue-language-server/node_modules/@vue/language-server"

local util = require 'lspconfig.util'

--------
-- C# --
--------
vim.lsp.config("csharp_ls", {
  cmd = { "csharp-ls" },
})

---------
-- Vue --
---------

vim.lsp.config("vtsls", {
    filetypes = {
        "javascript",
        "javascriptreact",
        "typescript",
        "typescriptreact",
        "vue",
    },
    settings = {
        vtsls = {
            tsserver = {
                globalPlugins = {
                    {
                        name = "@vue/typescript-plugin",
                        location = vue_language_server_path,
                        languages = { "vue" },
                        configNamespace = "typescript",
                    },
                },
            },
        },
    },
})

vim.lsp.enable({ "vue_ls", "vtsls" })

------------
-- Python --
------------

vim.lsp.config("ruff", {
    init_options = {
        settings = {
            lint = {
                enable = false,
            },
            showSyntaxErrors = false,
        },
    },
})

-------------
-- YAML --
-------------
-- .ans.yml extension registers ansible-ls
vim.filetype.add({
  pattern = {
    ["*.ans.yml"] = "yaml.ansible",
  },
})

-------------
-- Haskell --
-------------
vim.lsp.config("hls", {
    cmd = { "haskell-language-server-wrapper", "--lsp" },
    root_markers = {
        "hie.yaml",
        "stack.yaml",
        "cabal.project",
    },
    settings = {
        haskell = {
            formattingProvider = "fourmolu",
        },
    },
})

vim.lsp.enable("hls")

vim.api.nvim_create_autocmd("FileType", {
    pattern = "haskell",
    callback = function()
        vim.opt_local.tabstop = 2
        vim.opt_local.shiftwidth = 2
        vim.opt_local.softtabstop = 2
        vim.opt_local.expandtab = true
    end,
})
