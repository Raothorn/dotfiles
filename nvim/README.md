# Neovim

## LaTeX

VimTeX loads at startup so its filetype detection, syntax, and project support
are ready when a `.tex` file opens. `cmp-vimtex` adds LaTeX command and reference
completion to the existing nvim-cmp menu. LuaSnip completion and its current
Tab / Ctrl-L / Ctrl-H mappings remain available.

VimTeX is pinned to `v2.18` for compatibility with Neovim 0.10/0.11. Newer
VimTeX releases require Neovim 0.12.4 or later.

### Install

On the Ubuntu/i3 laptop:

```bash
sudo apt update
sudo apt install make latexmk texlive-latex-extra texlive-fonts-recommended texlive-pictures lmodern zathura zathura-pdf-poppler xdotool
```

After pulling these dotfiles, restart Neovim, run `:Lazy sync`, then restart
again to load the new plugins. Zathura is the configured PDF viewer; `xdotool`
supports integration with the i3/Xorg desktop.

### Compile and preview

Open `main.tex` or a chapter file in a LaTeX project. For chapter files, use a
root comment such as `% !TeX root = ../main.tex`; the `algebra-chapter-0` scaffold
already includes these comments.

The local leader is backslash, so type the following in Normal mode:

| Keys | Command | Action |
| --- | --- | --- |
| `\ll` | `:VimtexCompile` | Start/stop latexmk's automatic rebuild-on-save process |
| `\lv` | `:VimtexView` | Open the PDF or jump to the current source location |
| `\le` | `:VimtexErrors` | Show compilation errors |
| `\lk` | `:VimtexStop` | Stop the compiler |
| `\lc` | `:VimtexClean` | Clean auxiliary build files |
| `\li` | `:VimtexInfo` | Inspect project, compiler, and viewer settings |

These are VimTeX's buffer-local defaults, using backslash rather than Space.
Your Space-prefixed LSP mappings are separate.

VimTeX respects the project's `.latexmkrc`, including its output directory.
For `algebra-chapter-0`, the PDF and SyncTeX files therefore stay in `build/`,
matching `make`. Use either VimTeX's watcher or `make watch` for a project at a
time. Zathura reloads the PDF after successful builds; Ctrl-left-click in the
PDF jumps back to its source in Neovim when it was opened through VimTeX.

SyncTeX is enabled for source/PDF navigation. A graphical viewer needs the
desktop session; ordinary compilation also works in a terminal without one.

### Context-aware Lua snippets

VimTeX supplies the syntax information used by the LuaSnip guide. Tree-sitter
highlighting is disabled for the `latex` parser so VimTeX owns LaTeX syntax.
No new snippet triggers are defined by this setup.

For a future math-only snippet, define this in `luasnippets/tex.lua`:

```lua
local function in_mathzone()
    return vim.fn["vimtex#syntax#in_mathzone"]() == 1
end
```

Use `condition = in_mathzone` and `show_condition = in_mathzone` in the snippet's
options. The latter controls whether completion integrations offer it. Related
functions include `vimtex#syntax#in_comment()` and
`vimtex#env#is_inside("equation")`; the environment function returns a pair of
positions, not a boolean.

See [the snippet setup](luasnippets/README.md), `:help vimtex`, and
`:help vimtex-complete-nvim-cmp` for more details.
