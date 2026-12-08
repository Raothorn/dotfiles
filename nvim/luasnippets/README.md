# Lua snippets

Lua snippets load alongside the existing VS Code snippets in `../snippets/`.
Create `<filetype>.lua` here and return a table of snippets. Use `all.lua` for
global snippets; it contains the existing `ctitle` snippet.

## Keys

| Mode | Key | Action |
| --- | --- | --- |
| Insert | Ctrl-Space | Open completion |
| Insert | Tab | Accept completion when the menu is visible; otherwise normal Tab |
| Insert / Select | Ctrl-L / Ctrl-H | Next / previous snippet field |
| Visual | Leader-S | Cut and save the selection for the next snippet |
| Normal | Leader-S-E | Edit snippet files for the current filetype |

Leader is Space. Snippet navigation does not use Tab.

## Selected text

To create an editable field containing the last saved selection, load the helper
at the top of a snippet file:

```lua
local ls = require("luasnip")
local helpers = ls_tracked_dopackage("snippet_helpers")
```

Use `ls.dynamic_node(1, helpers.get_visual)` in the snippet body, adjusting the
index to the field's position. Without a saved selection, it creates an empty
editable field. To wrap text, select it, press Leader-S, then type and accept the
wrapping snippet. No wrapping triggers are predefined.

`ls_tracked_dopackage` is provided by LuaSnip's Lua loader. It tracks helper
dependencies so edits to the helper also reload the snippets using it. Ordinary
`require("snippet_helpers")` works too, but caches the helper module.

## Reloading

Saving a snippet file reloads it automatically. The Lua loader also watches for
changes made from other Neovim instances. Restart Neovim once after installing
these configuration changes.

Keep files that register snippets with `ls.add_snippets` out of this directory;
Lua-loaded snippet files should return their snippets instead. The former
`lua/snippets/global.lua` registration has moved to `all.lua`.

## Defining snippets

Use `ls.snippet` for a snippet, `ls.text_node` for fixed text, and
`ls.insert_node` for editable fields. `i(0)` is the final cursor position.
`require("luasnip.extras").rep(index)` mirrors an existing field.

Automatic snippets require `snippetType = "autosnippet"` on the individual
snippet; enabling autosnippets globally does not make every snippet automatic.
Add pattern triggers and language-specific conditions only when needed.

See the [LuaSnip guide](https://ejmastnak.com/tutorials/vim-latex/luasnip/) and
`:help luasnip` for more examples.

For LaTeX compilation, PDF preview, completion, and math-context checks, see
the [VimTeX setup](../README.md#latex).
