return {
    {
        -- Autocompletio
        'hrsh7th/nvim-cmp',
        dependencies = {
            'L3MON4D3/LuaSnip',
            'saadparwaiz1/cmp_luasnip',
            'micangl/cmp-vimtex',

            -- Adds LSP completion capabilities
            'hrsh7th/cmp-nvim-lsp',
            'hrsh7th/cmp-path',
            -- Adds a number of user-friendly snippets
            -- 'rafamadriz/friendly-snippets',
        },
        config = function()
            local cmp = require("cmp")
            local luasnip = require("luasnip")

            luasnip.config.set_config({
                history = true,
                update_events = "TextChanged,TextChangedI",
                enable_autosnippets = true,
                store_selection_keys = "<leader>s",
            })


            require("luasnip.loaders.from_vscode").lazy_load({
                paths = {
                    vim.fn.stdpath("config") .. "/snippets",
                },
            })

            require("luasnip.loaders.from_lua").lazy_load({
                paths = {
                    vim.fn.stdpath("config") .. "/luasnippets",
                },
                fs_event_providers = {
                    autocmd = true,
                    libuv = true,
                },
            })

            vim.keymap.set("n", "<leader>se", function()
                require("luasnip.loaders").edit_snippet_files()
            end, { desc = "Edit snippets for current filetype" })

            cmp.setup({
                snippet = {
                    expand = function(args)
                        luasnip.lsp_expand(args.body)
                    end,
                },
                mapping = cmp.mapping.preset.insert({
                    ["<C-Space>"] = cmp.mapping.complete(),

                    ["<Tab>"] = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.confirm({ select = true })
                        else
                            fallback()
                        end
                    end, { "i", "s" }),

                    ["<S-Tab>"] = cmp.mapping(function(fallback)
                        fallback()
                    end, { "i", "s" }),

                    ["<C-l>"] = cmp.mapping(function(fallback)
                        if luasnip.locally_jumpable(1) then
                            luasnip.jump(1)
                        else
                            fallback()
                        end
                    end, { "i", "s" }),

                    ["<C-h>"] = cmp.mapping(function(fallback)
                        if luasnip.locally_jumpable(-1) then
                            luasnip.jump(-1)
                        else
                            fallback()
                        end
                    end, { "i", "s" }),
                }),
                sources = {
                    { name = "nvim_lsp" },
                    { name = "luasnip" },
                    { name = "buffer" },
                    { name = "path" },
                    { name = "calc" },
                },
            })

            -- Add VimTeX completion only in LaTeX buffers, keeping the existing
            -- snippet, LSP, and path sources and all completion mappings.
            local tex_sources = vim.deepcopy(cmp.get_config().sources)
            table.insert(tex_sources, 1, { name = "vimtex" })
            cmp.setup.filetype("tex", { sources = tex_sources })

        end
    },
}
