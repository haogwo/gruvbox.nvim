local M = {}

M.config = {
    variant     = "dark-medium",
    italics     = true,
    transparent = false,
}

function M.setup(opts)
    M.config = vim.tbl_deep_extend("force", M.config, opts or {})
end

function M.load(variant)
    local palette    = require("gruvbox.palette")
    local highlights = require("gruvbox.highlights")

    local v = variant or M.config.variant
    local p = palette.get(v)

    vim.cmd("highlight clear")
    if vim.fn.exists("syntax_on") then
        vim.cmd("syntax reset")
    end
    vim.o.termguicolors = true
    vim.g.colors_name   = "gruvbox-" .. v
    vim.o.background    = p.is_dark and "dark" or "light"

    highlights.apply(p, M.config)
end

return M
