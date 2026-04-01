local M = {}

-- Dark variants share all colors except bg0
local dark_base = {
    bg1 = "#3c3836",
    bg2 = "#504945",
    bg3 = "#665c54",
    bg4 = "#7c6f64",
    fg0 = "#fbf1c7",
    fg1 = "#ebdbb2",
    fg2 = "#d5c4a1",
    fg3 = "#bdae93",
    fg4 = "#a89984",
    red           = "#cc241d",
    green         = "#98971a",
    yellow        = "#d79921",
    blue          = "#458588",
    magenta       = "#b16286",
    cyan          = "#689d6a",
    orange        = "#d65d0e",
    bright_red    = "#fb4934",
    bright_green  = "#b8bb26",
    bright_yellow = "#fabd2f",
    bright_blue   = "#83a598",
    bright_magenta = "#d3869b",
    bright_cyan   = "#8ec07c",
    bright_orange = "#fe8019",
    gray          = "#928374",
}

-- Light variants share all colors except bg0
local light_base = {
    bg1 = "#ebdbb2",
    bg2 = "#d5c4a1",
    bg3 = "#bdae93",
    bg4 = "#a89984",
    fg0 = "#282828",
    fg1 = "#3c3836",
    fg2 = "#504945",
    fg3 = "#665c54",
    fg4 = "#7c6f64",
    red           = "#cc241d",
    green         = "#98971a",
    yellow        = "#d79921",
    blue          = "#458588",
    magenta       = "#b16286",
    cyan          = "#689d6a",
    orange        = "#d65d0e",
    bright_red    = "#9d0006",
    bright_green  = "#79740e",
    bright_yellow = "#b57614",
    bright_blue   = "#076678",
    bright_magenta = "#8f3f71",
    bright_cyan   = "#427b58",
    bright_orange = "#af3a03",
    gray          = "#928374",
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
