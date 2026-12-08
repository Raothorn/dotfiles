return {
    {
        "lervag/vimtex",
        -- Newer VimTeX requires Neovim 0.12.4; retain 0.10/0.11 compatibility.
        tag = "v2.18",
        -- VimTeX needs to be available before TeX filetype detection runs.
        lazy = false,
        init = function()
            vim.g.tex_flavor = "latex"
            vim.g.vimtex_view_method = "zathura"
            vim.g.vimtex_compiler_method = "latexmk"
            vim.g.vimtex_compiler_latexmk = {
                continuous = 1,
                options = {
                    "-verbose",
                    "-file-line-error",
                    "-synctex=1",
                    "-interaction=nonstopmode",
                    "-halt-on-error",
                },
            }
            -- Output directories and engine overrides stay in each project's
            -- .latexmkrc / TeX root file rather than being forced globally.
        end,
    },
}
