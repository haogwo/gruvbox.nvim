local M = {}

-- Mirrors the palette in jdinhify/vscode-theme-gruvbox (src/shared.ts)
local dark_base = {
    bg1 = "#3c3836",
    bg2 = "#504945",
    bg3 = "#665c54",
    bg4 = "#7c6f64",
    grey = "#928374",
    fg0 = "#fbf1c7",
    fg1 = "#ebdbb2",
    fg2 = "#d5c4a1",
    fg3 = "#bdae93",
    fg4 = "#a89984",
    red1 = "#cc241d",
    red2 = "#fb4934",
    green1 = "#98971a",
    green2 = "#b8bb26",
    yellow1 = "#d79921",
    yellow2 = "#fabd2f",
    blue1 = "#458588",
    blue2 = "#83a598",
    purple1 = "#b16286",
    purple2 = "#d3869b",
    aqua1 = "#689d6a",
    aqua2 = "#8ec07c",
    orange1 = "#d65d0e",
    orange2 = "#fe8019",
}

local light_base = {
    bg1 = "#ebdbb2",
    bg2 = "#d5c4a1",
    bg3 = "#bdae93",
    bg4 = "#a89984",
    grey = "#928374",
    fg0 = "#282828",
    fg1 = "#3c3836",
    fg2 = "#504945",
    fg3 = "#665c54",
    fg4 = "#7c6f64",
    red1 = "#cc241d",
    red2 = "#9d0006",
    green1 = "#98971a",
    green2 = "#79740e",
    yellow1 = "#d79921",
    yellow2 = "#b57614",
    blue1 = "#458588",
    blue2 = "#076678",
    purple1 = "#b16286",
    purple2 = "#8f3f71",
    aqua1 = "#689d6a",
    aqua2 = "#427b58",
    orange1 = "#d65d0e",
    orange2 = "#af3a03",
}

M.variants = {
    ["dark-hard"] = vim.tbl_extend("force", dark_base, {
        bg0 = "#1d2021",
        is_dark = true,
    }),
    ["dark-medium"] = vim.tbl_extend("force", dark_base, {
        bg0 = "#282828",
        is_dark = true,
    }),
    ["dark-soft"] = vim.tbl_extend("force", dark_base, {
        bg0 = "#32302f",
        is_dark = true,
    }),
    ["light-hard"] = vim.tbl_extend("force", light_base, {
        bg0 = "#f9f5d7",
        is_dark = false,
    }),
    ["light-medium"] = vim.tbl_extend("force", light_base, {
        bg0 = "#fbf1c7",
        is_dark = false,
    }),
    ["light-soft"] = vim.tbl_extend("force", light_base, {
        bg0 = "#f2e5bc",
        is_dark = false,
    }),
}

function M.get(variant)
    local p = M.variants[variant]
    if not p then
        vim.notify("gruvbox.nvim: unknown variant '" .. variant .. "', falling back to dark-medium", vim.log.levels.WARN)
        p = M.variants["dark-medium"]
    end
    return p
end

return M
