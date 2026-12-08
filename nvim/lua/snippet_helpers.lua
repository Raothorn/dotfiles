local ls = require("luasnip")

local M = {}

-- Use the saved visual selection as an editable field, or start with an empty one.
function M.get_visual(_, parent)
    local selected = parent.snippet.env.LS_SELECT_RAW or {}
    local initial = #selected > 0 and selected or ""

    return ls.snippet_node(nil, {
        ls.insert_node(1, initial),
    })
end

return M
