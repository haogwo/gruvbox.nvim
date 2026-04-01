local M = {}

local function hi(name, val)
    vim.api.nvim_set_hl(0, name, val)
end

function M.apply(p, config)
    local italic = config.italics and true or nil

    -- ── Terminal colors ──────────────────────────────────────────────────────
    vim.g.terminal_color_0  = p.bg1
    vim.g.terminal_color_1  = p.red
    vim.g.terminal_color_2  = p.green
    vim.g.terminal_color_3  = p.yellow
    vim.g.terminal_color_4  = p.blue
    vim.g.terminal_color_5  = p.magenta
    vim.g.terminal_color_6  = p.cyan
    vim.g.terminal_color_7  = p.fg4
    vim.g.terminal_color_8  = p.gray
    vim.g.terminal_color_9  = p.bright_red
    vim.g.terminal_color_10 = p.bright_green
    vim.g.terminal_color_11 = p.bright_yellow
    vim.g.terminal_color_12 = p.bright_blue
    vim.g.terminal_color_13 = p.bright_magenta
    vim.g.terminal_color_14 = p.bright_cyan
    vim.g.terminal_color_15 = p.fg1

    local bg = config.transparent and "NONE" or p.bg0

    -- ── Base UI ──────────────────────────────────────────────────────────────
    hi("Normal",        { fg = p.fg1,  bg = bg })
    hi("NormalFloat",   { fg = p.fg1,  bg = p.bg1 })
    hi("NormalNC",      { fg = p.fg1,  bg = bg })
    hi("SignColumn",    { fg = p.fg4,  bg = p.bg1 })
    hi("FoldColumn",    { fg = p.gray, bg = p.bg1 })
    hi("Folded",        { fg = p.gray, bg = p.bg1, italic = italic })
    hi("ColorColumn",   { bg = p.bg1 })
    hi("CursorLine",    { bg = p.bg1 })
    hi("CursorColumn",  { bg = p.bg1 })
    hi("CursorLineNr",  { fg = p.bright_yellow, bold = true })
    hi("LineNr",        { fg = p.bg4 })
    hi("VertSplit",     { fg = p.bg3, bg = p.bg0 })
    hi("WinSeparator",  { fg = p.bg3, bg = p.bg0 })
    hi("EndOfBuffer",   { fg = p.bg3 })
    hi("NonText",       { fg = p.bg4 })
    hi("SpecialKey",    { fg = p.bg4 })
    hi("Whitespace",    { fg = p.bg4 })
    hi("Conceal",       { fg = p.blue })

    -- ── Cursor / Selection ───────────────────────────────────────────────────
    hi("Cursor",        { reverse = true })
    hi("TermCursor",    { reverse = true })
    hi("Visual",        { bg = p.bg3 })
    hi("VisualNOS",     { bg = p.bg3 })
    hi("MatchParen",    { bg = p.bg3, bold = true })

    -- ── Search ───────────────────────────────────────────────────────────────
    hi("Search",        { fg = p.bg0,  bg = p.bright_yellow })
    hi("IncSearch",     { fg = p.bg0,  bg = p.bright_orange })
    hi("CurSearch",     { fg = p.bg0,  bg = p.bright_orange })
    hi("Substitute",    { fg = p.bg0,  bg = p.bright_red })

    -- ── Statusline ───────────────────────────────────────────────────────────
    hi("StatusLine",    { fg = p.fg1, bg = p.bg2 })
    hi("StatusLineNC",  { fg = p.fg4, bg = p.bg1 })
    hi("WinBar",        { fg = p.fg1, bg = p.bg0 })
    hi("WinBarNC",      { fg = p.fg4, bg = p.bg0 })

    -- ── Tabline ──────────────────────────────────────────────────────────────
    hi("TabLine",       { fg = p.fg4, bg = p.bg1 })
    hi("TabLineFill",   { bg = p.bg1 })
    hi("TabLineSel",    { fg = p.fg1, bg = p.bg0, bold = true })

    -- ── Popup menu ───────────────────────────────────────────────────────────
    hi("Pmenu",         { fg = p.fg1, bg = p.bg2 })
    hi("PmenuSel",      { fg = p.bg2, bg = p.bright_blue, bold = true })
    hi("PmenuSbar",     { bg = p.bg2 })
    hi("PmenuThumb",    { bg = p.bg4 })

    -- ── Messages ─────────────────────────────────────────────────────────────
    hi("ErrorMsg",      { fg = p.bright_red, bold = true })
    hi("WarningMsg",    { fg = p.bright_yellow })
    hi("ModeMsg",       { fg = p.bright_yellow, bold = true })
    hi("MoreMsg",       { fg = p.bright_yellow })
    hi("Question",      { fg = p.bright_blue })
    hi("Title",         { fg = p.bright_green, bold = true })

    -- ── Diff ─────────────────────────────────────────────────────────────────
    hi("DiffAdd",       { bg = p.is_dark and "#34381b" or "#d9e8a0" })
    hi("DiffChange",    { bg = p.is_dark and "#0e363e" or "#c5dbdf" })
    hi("DiffDelete",    { fg = p.bright_red, bg = p.is_dark and "#402120" or "#f2c6c5" })
    hi("DiffText",      { bg = p.is_dark and "#1d5c63" or "#87c6cc", bold = true })

    -- ── Spell ────────────────────────────────────────────────────────────────
    hi("SpellBad",      { undercurl = true, sp = p.bright_red })
    hi("SpellCap",      { undercurl = true, sp = p.bright_blue })
    hi("SpellRare",     { undercurl = true, sp = p.bright_magenta })
    hi("SpellLocal",    { undercurl = true, sp = p.bright_cyan })

    -- ── Quickfix / Float ─────────────────────────────────────────────────────
    hi("QuickFixLine",  { bg = p.bg1, bold = true })
    hi("WildMenu",      { fg = p.bg0, bg = p.bright_blue })
    hi("FloatBorder",   { fg = p.bg4, bg = p.bg1 })
    hi("FloatTitle",    { fg = p.bright_yellow, bg = p.bg1, bold = true })

    -- ── Syntax ───────────────────────────────────────────────────────────────
    hi("Comment",       { fg = p.gray, italic = italic })
    hi("Todo",          { fg = p.bg0, bg = p.bright_yellow, bold = true })

    hi("Constant",      { fg = p.bright_magenta })
    hi("String",        { fg = p.bright_green })
    hi("Character",     { fg = p.bright_green })
    hi("Number",        { fg = p.bright_magenta })
    hi("Boolean",       { fg = p.bright_orange })
    hi("Float",         { fg = p.bright_magenta })

    hi("Identifier",    { fg = p.bright_blue })
    hi("Function",      { fg = p.bright_green, bold = true })

    hi("Statement",     { fg = p.bright_orange })
    hi("Conditional",   { fg = p.bright_orange })
    hi("Repeat",        { fg = p.bright_orange })
    hi("Label",         { fg = p.bright_orange })
    hi("Operator",      { fg = p.bright_orange })
    hi("Keyword",       { fg = p.bright_orange })
    hi("Exception",     { fg = p.bright_orange })

    hi("PreProc",       { fg = p.bright_cyan })
    hi("Include",       { fg = p.bright_cyan })
    hi("Define",        { fg = p.bright_cyan })
    hi("Macro",         { fg = p.bright_cyan })
    hi("PreCondit",     { fg = p.bright_cyan })

    hi("Type",          { fg = p.bright_yellow })
    hi("StorageClass",  { fg = p.bright_orange })
    hi("Structure",     { fg = p.bright_cyan })
    hi("Typedef",       { fg = p.bright_yellow })

    hi("Special",       { fg = p.bright_orange })
    hi("SpecialChar",   { fg = p.bright_orange })
    hi("Delimiter",     { fg = p.fg2 })
    hi("Debug",         { fg = p.bright_red })
    hi("Underlined",    { underline = true })
    hi("Ignore",        { fg = p.bg4 })
    hi("Error",         { fg = p.bright_red, bold = true })

    -- ── Treesitter ───────────────────────────────────────────────────────────
    hi("@comment",              { link = "Comment" })
    hi("@comment.todo",         { link = "Todo" })
    hi("@string",                 { link = "String" })
    hi("@string.escape",          { fg = p.bright_red })
    hi("@string.special",         { fg = p.bright_orange })
    hi("@string.special.url",     { fg = p.bright_blue, underline = true })
    hi("@string.special.symbol",  { fg = p.bright_magenta })
    hi("@string.regexp",          { fg = p.bright_orange })
    hi("@string.doc",             { fg = p.gray, italic = italic })
    hi("@character",              { link = "Character" })
    hi("@character.special",      { fg = p.bright_orange })
    hi("@number",                 { link = "Number" })
    hi("@number.float",           { link = "Float" })
    hi("@float",                  { link = "Float" })
    hi("@boolean",                { link = "Boolean" })

    hi("@keyword",                        { fg = p.bright_orange, italic = italic })
    hi("@keyword.function",               { fg = p.bright_orange, italic = italic })
    hi("@keyword.import",                 { fg = p.bright_orange, italic = italic })
    hi("@keyword.return",                 { fg = p.bright_orange })
    hi("@keyword.operator",               { fg = p.bright_orange })
    hi("@keyword.exception",              { fg = p.bright_orange })
    hi("@keyword.conditional",            { fg = p.bright_orange, italic = italic })
    hi("@keyword.conditional.ternary",    { fg = p.bright_orange })
    hi("@keyword.repeat",                 { fg = p.bright_orange })
    hi("@keyword.coroutine",              { fg = p.bright_orange, italic = italic })
    hi("@keyword.directive",              { fg = p.bright_cyan })
    hi("@keyword.debug",                  { fg = p.bright_red })
    hi("@keyword.storage",                { fg = p.bright_orange })
    -- 旧版 treesitter 兼容
    hi("@conditional",                    { fg = p.bright_orange, italic = italic })
    hi("@repeat",                         { fg = p.bright_orange })
    hi("@exception",                      { fg = p.bright_orange })
    hi("@operator",                       { link = "Operator" })

    hi("@variable",             { fg = p.fg1 })
    hi("@variable.builtin",     { fg = p.bright_orange })
    hi("@variable.parameter",   { fg = p.fg2 })
    hi("@variable.member",      { fg = p.bright_blue })

    hi("@function",             { fg = p.bright_green, bold = true })
    hi("@function.builtin",     { fg = p.bright_orange, bold = true })
    hi("@function.call",        { fg = p.bright_green })
    hi("@function.macro",       { fg = p.bright_cyan })
    hi("@function.method",      { fg = p.bright_green, bold = true })
    hi("@function.method.call", { fg = p.bright_green })
    hi("@constructor",          { fg = p.bright_yellow })
    -- 旧版兼容
    hi("@method",               { fg = p.bright_green, bold = true })
    hi("@method.call",          { fg = p.bright_green })

    hi("@type",                 { link = "Type" })
    hi("@type.builtin",         { fg = p.bright_orange })
    hi("@type.definition",      { fg = p.bright_yellow, bold = true })

    hi("@constant",             { fg = p.bright_magenta })
    hi("@constant.builtin",     { fg = p.bright_orange })
    hi("@constant.macro",       { fg = p.bright_cyan })

    hi("@namespace",            { fg = p.bright_cyan })
    hi("@module",               { fg = p.bright_cyan })
    hi("@module.builtin",       { fg = p.bright_orange })
    hi("@include",              { fg = p.bright_cyan })
    hi("@attribute",            { fg = p.bright_cyan })
    hi("@attribute.builtin",    { fg = p.bright_orange })
    hi("@label",                { fg = p.bright_red })
    -- 旧版兼容
    hi("@field",                { fg = p.bright_blue })
    hi("@property",             { fg = p.bright_blue })
    hi("@parameter",            { fg = p.fg2 })
    hi("@storageclass",         { fg = p.bright_orange })

    hi("@punctuation.bracket",  { fg = p.fg2 })
    hi("@punctuation.delimiter",{ fg = p.fg2 })
    hi("@punctuation.special",  { fg = p.bright_orange })

    hi("@tag",                  { fg = p.bright_red })
    hi("@tag.attribute",        { fg = p.bright_yellow })
    hi("@tag.delimiter",        { fg = p.fg4 })

    hi("@markup.heading",         { fg = p.bright_green, bold = true })
    hi("@markup.heading.1",       { fg = p.bright_red, bold = true })
    hi("@markup.heading.2",       { fg = p.bright_orange, bold = true })
    hi("@markup.heading.3",       { fg = p.bright_yellow, bold = true })
    hi("@markup.heading.4",       { fg = p.bright_green, bold = true })
    hi("@markup.heading.5",       { fg = p.bright_blue, bold = true })
    hi("@markup.heading.6",       { fg = p.bright_magenta, bold = true })
    hi("@markup.link",            { fg = p.bright_blue, underline = true })
    hi("@markup.link.url",        { fg = p.bright_blue, underline = true })
    hi("@markup.link.label",      { fg = p.bright_cyan })
    hi("@markup.raw",             { fg = p.bright_cyan })
    hi("@markup.raw.block",       { fg = p.bright_cyan })
    hi("@markup.strong",          { bold = true })
    hi("@markup.italic",          { italic = true })
    hi("@markup.strikethrough",   { strikethrough = true })
    hi("@markup.quote",           { fg = p.gray, italic = italic })
    hi("@markup.list",            { fg = p.bright_orange })
    hi("@markup.list.checked",    { fg = p.bright_green })
    hi("@markup.list.unchecked",  { fg = p.fg4 })

    -- ── Diff (treesitter diff parser) ────────────────────────────────────────
    hi("@diff.plus",    { link = "DiffAdd" })
    hi("@diff.minus",   { link = "DiffDelete" })
    hi("@diff.delta",   { link = "DiffChange" })

    -- ── LSP Semantic Tokens (@lsp.type.*) ───────────────────────────────────
    hi("@lsp.type.class",         { fg = p.bright_yellow })
    hi("@lsp.type.type",          { fg = p.bright_yellow })
    hi("@lsp.type.typeParameter", { fg = p.bright_yellow, italic = italic })
    hi("@lsp.type.enum",          { fg = p.bright_yellow })
    hi("@lsp.type.enumMember",    { fg = p.bright_magenta })
    hi("@lsp.type.struct",        { fg = p.bright_yellow })
    hi("@lsp.type.interface",     { fg = p.bright_cyan })
    hi("@lsp.type.namespace",     { fg = p.bright_cyan })
    hi("@lsp.type.module",        { fg = p.bright_cyan })
    hi("@lsp.type.function",      { fg = p.bright_green, bold = true })
    hi("@lsp.type.method",        { fg = p.bright_green, bold = true })
    hi("@lsp.type.variable",      { fg = p.fg1 })
    hi("@lsp.type.parameter",     { fg = p.fg2 })
    hi("@lsp.type.property",      { fg = p.bright_blue })
    hi("@lsp.type.keyword",       { fg = p.bright_orange })
    hi("@lsp.type.string",        { fg = p.bright_green })
    hi("@lsp.type.number",        { fg = p.bright_magenta })
    hi("@lsp.type.comment",       { fg = p.gray, italic = italic })
    hi("@lsp.type.decorator",     { fg = p.bright_orange })
    hi("@lsp.type.builtinType",   { fg = p.bright_orange })
    hi("@lsp.type.selfParameter", { fg = p.bright_orange, italic = italic })
    hi("@lsp.type.clsParameter",  { fg = p.bright_orange, italic = italic })

    -- typemod 修饰符：只处理需要覆盖默认的情况
    hi("@lsp.typemod.class.defaultLibrary",    { fg = p.bright_orange })
    hi("@lsp.typemod.type.defaultLibrary",     { fg = p.bright_orange })
    hi("@lsp.typemod.function.defaultLibrary", { fg = p.bright_orange, bold = true })
    hi("@lsp.typemod.variable.defaultLibrary", { fg = p.bright_orange })
    hi("@lsp.typemod.variable.readonly",       { fg = p.bright_magenta })

    -- ── LSP Diagnostics ──────────────────────────────────────────────────────
    hi("DiagnosticError",            { fg = p.bright_red })
    hi("DiagnosticWarn",             { fg = p.bright_yellow })
    hi("DiagnosticInfo",             { fg = p.bright_blue })
    hi("DiagnosticHint",             { fg = p.bright_cyan })
    hi("DiagnosticOk",               { fg = p.bright_green })

    hi("DiagnosticVirtualTextError", { fg = p.bright_red,    bg = p.is_dark and "#402120" or "#f2c6c5", italic = italic })
    hi("DiagnosticVirtualTextWarn",  { fg = p.bright_yellow, bg = p.is_dark and "#3d3000" or "#f5e8aa", italic = italic })
    hi("DiagnosticVirtualTextInfo",  { fg = p.bright_blue,   bg = p.is_dark and "#0d2e44" or "#c2ddf5", italic = italic })
    hi("DiagnosticVirtualTextHint",  { fg = p.bright_cyan,   bg = p.is_dark and "#0d3228" or "#c2f0e8", italic = italic })

    hi("DiagnosticUnderlineError",   { undercurl = true, sp = p.bright_red })
    hi("DiagnosticUnderlineWarn",    { undercurl = true, sp = p.bright_yellow })
    hi("DiagnosticUnderlineInfo",    { undercurl = true, sp = p.bright_blue })
    hi("DiagnosticUnderlineHint",    { undercurl = true, sp = p.bright_cyan })

    hi("DiagnosticSignError",        { fg = p.bright_red })
    hi("DiagnosticSignWarn",         { fg = p.bright_yellow })
    hi("DiagnosticSignInfo",         { fg = p.bright_blue })
    hi("DiagnosticSignHint",         { fg = p.bright_cyan })

    hi("LspReferenceText",           { bg = p.bg3 })
    hi("LspReferenceRead",           { bg = p.bg3 })
    hi("LspReferenceWrite",          { bg = p.bg3, underline = true })
    hi("LspInlayHint",               { fg = p.gray, italic = italic })
    hi("LspCodeLens",                { fg = p.gray, italic = italic })

    -- ── Telescope ────────────────────────────────────────────────────────────
    hi("TelescopeBorder",        { fg = p.bg4, bg = p.bg0 })
    hi("TelescopeNormal",        { fg = p.fg1, bg = p.bg0 })
    hi("TelescopePromptBorder",  { fg = p.bright_yellow, bg = p.bg1 })
    hi("TelescopePromptNormal",  { fg = p.fg1, bg = p.bg1 })
    hi("TelescopePromptPrefix",  { fg = p.bright_orange })
    hi("TelescopeSelection",     { fg = p.fg1, bg = p.bg2, bold = true })
    hi("TelescopeSelectionCaret",{ fg = p.bright_yellow })
    hi("TelescopeMatching",      { fg = p.bright_orange, bold = true })
    hi("TelescopeResultsBorder", { fg = p.bg4, bg = p.bg0 })
    hi("TelescopePreviewBorder", { fg = p.bg4, bg = p.bg0 })

    -- ── GitSigns ─────────────────────────────────────────────────────────────
    hi("GitSignsAdd",    { fg = p.bright_green })
    hi("GitSignsChange", { fg = p.bright_yellow })
    hi("GitSignsDelete", { fg = p.bright_red })
    hi("GitSignsAddNr",    { fg = p.bright_green })
    hi("GitSignsChangeNr", { fg = p.bright_yellow })
    hi("GitSignsDeleteNr", { fg = p.bright_red })

    -- ── nvim-cmp ─────────────────────────────────────────────────────────────
    hi("CmpItemAbbr",           { fg = p.fg2 })
    hi("CmpItemAbbrMatch",      { fg = p.bright_orange, bold = true })
    hi("CmpItemAbbrMatchFuzzy", { fg = p.bright_orange })
    hi("CmpItemKind",           { fg = p.bright_blue })
    hi("CmpItemMenu",           { fg = p.gray })
end

return M
