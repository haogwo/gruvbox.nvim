local M = {}

local function mix(top, bottom, alpha)
    local tr, tg, tb = tonumber(top:sub(2, 3), 16), tonumber(top:sub(4, 5), 16), tonumber(top:sub(6, 7), 16)
    local br, bg, bb = tonumber(bottom:sub(2, 3), 16), tonumber(bottom:sub(4, 5), 16), tonumber(bottom:sub(6, 7), 16)
    local a = alpha / 255
    local function ch(x, y)
        return math.floor(x * a + y * (1 - a) + 0.5)
    end
    return string.format("#%02x%02x%02x", ch(tr, br), ch(tg, bg), ch(tb, bb))
end

local function hi(name, val)
    vim.api.nvim_set_hl(0, name, val)
end

function M.apply(p, config)
    local italic = config.italics and true or nil
    local bg = config.transparent and "NONE" or p.bg0

    -- Same alpha blending as VSCode renders over the editor background
    local function over(color, alpha)
        return mix(color, p.bg0, alpha)
    end

    local line_bg = over(p.bg1, 96)
    local select_bg = over(p.aqua1, 64)
    local hover_bg = over(p.yellow2, 64)
    local list_sel_bg = over(p.bg1, 128)
    local pmenu_sel_bg = over(p.bg1, 96)
    local orange_bg = over(p.orange2, 48)
    local blue_bg = over(p.blue2, 112)
    local red_bg = over(p.red2, 48)
    local green_bg = over(p.green2, 48)
    local change_bg = over(p.blue2, 48)
    local whitespace = over(p.fg4, 32)
    local nontext = over(p.fg4, 96)
    local scrollbar = over(p.bg2, 153)

    -- ── Terminal colors ──────────────────────────────────────────────────────
    vim.g.terminal_color_0  = p.bg1
    vim.g.terminal_color_1  = p.red1
    vim.g.terminal_color_2  = p.green1
    vim.g.terminal_color_3  = p.yellow1
    vim.g.terminal_color_4  = p.blue1
    vim.g.terminal_color_5  = p.purple1
    vim.g.terminal_color_6  = p.aqua1
    vim.g.terminal_color_7  = p.fg4
    vim.g.terminal_color_8  = p.grey
    vim.g.terminal_color_9  = p.red2
    vim.g.terminal_color_10 = p.green2
    vim.g.terminal_color_11 = p.yellow2
    vim.g.terminal_color_12 = p.blue2
    vim.g.terminal_color_13 = p.purple2
    vim.g.terminal_color_14 = p.aqua2
    vim.g.terminal_color_15 = p.fg1

    -- ── Base UI ──────────────────────────────────────────────────────────────
    hi("Normal",        { fg = p.fg1, bg = bg })
    hi("NormalNC",      { fg = p.fg1, bg = bg })
    hi("NormalFloat",   { fg = p.fg1, bg = p.bg0 })
    hi("MsgArea",       { fg = p.fg1, bg = bg })
    hi("SignColumn",    { fg = p.bg4, bg = bg })
    hi("FoldColumn",    { fg = p.bg4, bg = bg })
    hi("Folded",        { fg = p.grey, bg = p.bg1, italic = italic })
    hi("ColorColumn",   { bg = p.bg1 })
    hi("CursorLine",    { bg = line_bg })
    hi("CursorColumn",  { bg = line_bg })
    hi("CursorLineNr",  { fg = p.yellow2, bold = true })
    hi("LineNr",        { fg = p.bg3 })
    hi("VertSplit",     { fg = p.bg1, bg = bg })
    hi("WinSeparator",  { fg = p.bg1, bg = bg })
    hi("EndOfBuffer",   { fg = p.bg1 })
    hi("NonText",       { fg = nontext })
    hi("SpecialKey",    { fg = nontext })
    hi("Whitespace",    { fg = whitespace })
    hi("Conceal",       { fg = p.blue2 })

    -- ── Cursor / Selection ───────────────────────────────────────────────────
    hi("Cursor",        { reverse = true })
    hi("TermCursor",    { reverse = true })
    hi("Visual",        { bg = select_bg })
    hi("VisualNOS",     { bg = select_bg })
    hi("MatchParen",    { bg = over(p.grey, 128), bold = true })

    -- ── Search ───────────────────────────────────────────────────────────────
    hi("Search",        { fg = p.fg1, bg = orange_bg })
    hi("IncSearch",     { fg = p.fg0, bg = blue_bg, bold = true })
    hi("CurSearch",     { fg = p.fg0, bg = blue_bg, bold = true })
    hi("Substitute",    { fg = p.fg0, bg = p.red2 })

    -- ── Statusline / Winbar ──────────────────────────────────────────────────
    hi("StatusLine",    { fg = p.fg1, bg = bg })
    hi("StatusLineNC",  { fg = p.fg4, bg = bg })
    hi("WinBar",        { fg = p.fg1, bg = bg })
    hi("WinBarNC",      { fg = p.fg4, bg = bg })

    -- ── Tabline ──────────────────────────────────────────────────────────────
    hi("TabLine",       { fg = p.fg4, bg = bg })
    hi("TabLineFill",   { bg = bg })
    hi("TabLineSel",    { fg = p.fg1, bg = p.bg1 })

    -- ── Popup menu ───────────────────────────────────────────────────────────
    hi("Pmenu",         { fg = p.fg1, bg = p.bg0 })
    hi("PmenuSel",      { fg = p.fg1, bg = pmenu_sel_bg, bold = true })
    hi("PmenuKind",     { fg = p.blue2, bg = p.bg0 })
    hi("PmenuKindSel",  { fg = p.blue2, bg = pmenu_sel_bg })
    hi("PmenuExtra",    { fg = p.grey, bg = p.bg0 })
    hi("PmenuExtraSel", { fg = p.grey, bg = pmenu_sel_bg })
    hi("PmenuSbar",     { bg = scrollbar })
    hi("PmenuThumb",    { bg = p.bg4 })
    hi("WildMenu",      { fg = p.fg1, bg = pmenu_sel_bg, bold = true })

    -- ── Messages ─────────────────────────────────────────────────────────────
    hi("ErrorMsg",      { fg = p.red2, bold = true })
    hi("WarningMsg",    { fg = p.yellow2 })
    hi("ModeMsg",       { fg = p.yellow2, bold = true })
    hi("MoreMsg",       { fg = p.yellow2 })
    hi("Question",      { fg = p.blue2 })
    hi("Title",         { fg = p.green2, bold = true })

    -- ── Diff ─────────────────────────────────────────────────────────────────
    hi("DiffAdd",       { bg = green_bg })
    hi("DiffChange",    { bg = change_bg })
    hi("DiffDelete",    { fg = p.red2, bg = red_bg })
    hi("DiffText",      { bg = blue_bg, bold = true })

    -- ── Spell ────────────────────────────────────────────────────────────────
    hi("SpellBad",      { undercurl = true, sp = p.red2 })
    hi("SpellCap",      { undercurl = true, sp = p.blue2 })
    hi("SpellRare",     { undercurl = true, sp = p.purple2 })
    hi("SpellLocal",    { undercurl = true, sp = p.aqua2 })

    -- ── Quickfix / Float ─────────────────────────────────────────────────────
    hi("QuickFixLine",  { bg = list_sel_bg, bold = true })
    hi("FloatBorder",   { fg = p.bg1, bg = p.bg0 })
    hi("FloatTitle",    { fg = p.fg1, bg = p.bg0, bold = true })
    hi("FloatFooter",   { fg = p.grey, bg = p.bg0 })

    -- ── Syntax ───────────────────────────────────────────────────────────────
    hi("Comment",       { fg = p.grey, italic = italic })
    hi("Todo",          { fg = p.bg0, bg = p.yellow2, bold = true })

    hi("Constant",      { fg = p.purple2 })
    hi("String",        { fg = p.green2 })
    hi("Character",     { fg = p.green2 })
    hi("Number",        { fg = p.purple2 })
    hi("Boolean",       { fg = p.purple2 })
    hi("Float",         { fg = p.purple2 })

    hi("Identifier",    { fg = p.blue2 })
    hi("Function",      { fg = p.aqua2 })

    hi("Statement",     { fg = p.red2 })
    hi("Conditional",   { fg = p.red2 })
    hi("Repeat",        { fg = p.red2 })
    hi("Label",         { fg = p.red2 })
    hi("Operator",      { fg = p.aqua2 })
    hi("Keyword",       { fg = p.red2 })
    hi("Exception",     { fg = p.red2 })

    hi("PreProc",       { fg = p.orange2 })
    hi("Include",       { fg = p.aqua2 })
    hi("Define",        { fg = p.orange2 })
    hi("Macro",         { fg = p.orange2 })
    hi("PreCondit",     { fg = p.orange2 })

    hi("Type",          { fg = p.yellow2 })
    hi("StorageClass",  { fg = p.orange2 })
    hi("Structure",     { fg = p.yellow2 })
    hi("Typedef",       { fg = p.yellow2 })

    hi("Special",       { fg = p.orange2 })
    hi("SpecialChar",   { fg = p.orange2 })
    hi("Tag",           { fg = p.aqua2 })
    hi("Delimiter",     { fg = p.fg4 })
    hi("Debug",         { fg = p.red2 })
    hi("Underlined",    { fg = p.blue2, underline = true })
    hi("Ignore",        { fg = p.bg4 })
    hi("Error",         { fg = p.red2, bold = true })

    -- ── Treesitter ───────────────────────────────────────────────────────────
    hi("@comment",               { link = "Comment" })
    hi("@comment.documentation", { fg = p.grey, italic = italic })
    hi("@comment.error",         { fg = p.red2, bold = true })
    hi("@comment.warning",       { fg = p.yellow2, bold = true })
    hi("@comment.todo",          { link = "Todo" })
    hi("@comment.note",          { fg = p.blue2, bold = true })

    hi("@string",                { fg = p.green2 })
    hi("@string.documentation",  { fg = p.grey, italic = italic })
    hi("@string.escape",         { fg = p.red2 })
    hi("@string.regexp",         { fg = p.orange2 })
    hi("@string.special",        { fg = p.orange2 })
    hi("@string.special.url",    { fg = p.purple2, underline = true })
    hi("@string.special.symbol", { fg = p.purple2 })
    hi("@string.special.path",   { fg = p.aqua2 })
    hi("@character",             { fg = p.green2 })
    hi("@character.special",     { fg = p.orange2 })
    hi("@number",                { fg = p.purple2 })
    hi("@number.float",          { fg = p.purple2 })
    hi("@float",                 { fg = p.purple2 })
    hi("@boolean",               { fg = p.purple2 })

    hi("@keyword",                    { fg = p.red2 })
    hi("@keyword.function",           { fg = p.orange2 })
    hi("@keyword.import",             { fg = p.aqua2 })
    hi("@keyword.return",             { fg = p.red2 })
    hi("@keyword.operator",           { fg = p.aqua2 })
    hi("@keyword.exception",          { fg = p.red2 })
    hi("@keyword.conditional",        { fg = p.red2 })
    hi("@keyword.conditional.ternary",{ fg = p.aqua2 })
    hi("@keyword.repeat",             { fg = p.red2 })
    hi("@keyword.coroutine",          { fg = p.red2 })
    hi("@keyword.directive",          { fg = p.aqua2 })
    hi("@keyword.debug",              { fg = p.red2 })
    hi("@keyword.storage",            { fg = p.orange2 })
    hi("@keyword.modifier",           { fg = p.orange2 })
    hi("@keyword.type",               { fg = p.orange2 })
    -- 旧版 treesitter 兼容
    hi("@conditional",                { fg = p.red2 })
    hi("@repeat",                     { fg = p.red2 })
    hi("@exception",                  { fg = p.red2 })
    hi("@operator",                   { fg = p.aqua2 })

    hi("@variable",             { fg = p.blue2 })
    hi("@variable.builtin",     { fg = p.orange2 })
    hi("@variable.parameter",   { fg = p.blue2 })
    hi("@variable.member",      { fg = p.blue2 })

    hi("@function",             { fg = p.aqua2 })
    hi("@function.builtin",     { fg = p.orange2 })
    hi("@function.call",        { fg = p.aqua2 })
    hi("@function.macro",       { fg = p.aqua2 })
    hi("@function.method",      { fg = p.aqua2 })
    hi("@function.method.call", { fg = p.aqua2 })
    hi("@constructor",          { fg = p.yellow2 })
    -- 旧版兼容
    hi("@method",               { fg = p.aqua2 })
    hi("@method.call",          { fg = p.aqua2 })

    hi("@type",                 { fg = p.yellow2 })
    hi("@type.builtin",         { fg = p.yellow2 })
    hi("@type.definition",      { fg = p.yellow2 })
    hi("@type.qualifier",       { fg = p.orange2 })

    hi("@constant",             { fg = p.purple2 })
    hi("@constant.builtin",     { fg = p.purple2 })
    hi("@constant.macro",       { fg = p.purple2 })

    hi("@namespace",            { fg = p.aqua2 })
    hi("@module",               { fg = p.aqua2 })
    hi("@module.builtin",       { fg = p.orange2 })
    hi("@include",              { fg = p.aqua2 })
    hi("@attribute",            { fg = p.yellow2, bold = true })
    hi("@attribute.builtin",    { fg = p.yellow2, bold = true })
    hi("@decorator",            { fg = p.yellow2, bold = true })
    hi("@label",                { fg = p.red2 })
    -- 旧版兼容
    hi("@field",                { fg = p.blue2 })
    hi("@property",             { fg = p.aqua1 })
    hi("@parameter",            { fg = p.blue2 })
    hi("@storageclass",         { fg = p.orange2 })

    hi("@punctuation.bracket",  { fg = p.fg2 })
    hi("@punctuation.delimiter",{ fg = p.fg4 })
    hi("@punctuation.special",  { fg = p.orange2 })

    hi("@tag",                  { fg = p.aqua2, bold = true })
    hi("@tag.attribute",        { fg = p.yellow2 })
    hi("@tag.delimiter",        { fg = p.blue2 })

    hi("@markup.heading",         { fg = p.orange2, bold = true })
    hi("@markup.heading.1",       { fg = p.red2, bold = true })
    hi("@markup.heading.2",       { fg = p.orange2, bold = true })
    hi("@markup.heading.3",       { fg = p.yellow2, bold = true })
    hi("@markup.heading.4",       { fg = p.green2, bold = true })
    hi("@markup.heading.5",       { fg = p.blue2, bold = true })
    hi("@markup.heading.6",       { fg = p.purple2, bold = true })
    hi("@markup.link",            { fg = p.purple2, underline = true })
    hi("@markup.link.url",        { fg = p.purple2, underline = true })
    hi("@markup.link.label",      { fg = p.grey, underline = true })
    hi("@markup.raw",             { fg = p.aqua2 })
    hi("@markup.raw.block",       { fg = p.aqua2 })
    hi("@markup.strong",          { bold = true })
    hi("@markup.italic",          { italic = true })
    hi("@markup.strikethrough",   { strikethrough = true })
    hi("@markup.underline",       { underline = true })
    hi("@markup.quote",           { fg = p.grey, italic = italic })
    hi("@markup.list",            { fg = p.blue2 })
    hi("@markup.list.checked",    { fg = p.green2 })
    hi("@markup.list.unchecked",  { fg = p.fg4 })

    -- ── Diff (treesitter diff parser) ────────────────────────────────────────
    hi("@diff.plus",    { link = "DiffAdd" })
    hi("@diff.minus",   { link = "DiffDelete" })
    hi("@diff.delta",   { link = "DiffChange" })

    -- ── LSP Semantic Tokens (@lsp.type.*) ───────────────────────────────────
    hi("@lsp.type.class",         { fg = p.yellow2 })
    hi("@lsp.type.type",          { fg = p.yellow2 })
    hi("@lsp.type.typeParameter", { fg = p.yellow2 })
    hi("@lsp.type.enum",          { fg = p.yellow2 })
    hi("@lsp.type.enumMember",    { fg = p.purple2 })
    hi("@lsp.type.struct",        { fg = p.yellow2 })
    hi("@lsp.type.interface",     { fg = p.yellow2 })
    hi("@lsp.type.namespace",     { fg = p.aqua2 })
    hi("@lsp.type.module",        { fg = p.aqua2 })
    hi("@lsp.type.function",      { fg = p.aqua2 })
    hi("@lsp.type.method",        { fg = p.aqua2 })
    hi("@lsp.type.variable",      { fg = p.fg1 })
    hi("@lsp.type.parameter",     { fg = p.blue2 })
    hi("@lsp.type.property",      { fg = p.blue2 })
    hi("@lsp.type.keyword",       { fg = p.red2 })
    hi("@lsp.type.string",        { fg = p.green2 })
    hi("@lsp.type.number",        { fg = p.purple2 })
    hi("@lsp.type.comment",       { fg = p.grey, italic = italic })
    hi("@lsp.type.decorator",     { fg = p.yellow2, bold = true })
    hi("@lsp.type.builtinType",   { fg = p.yellow2 })
    hi("@lsp.type.selfParameter", { fg = p.blue2 })
    hi("@lsp.type.clsParameter",  { fg = p.blue2 })

    -- typemod 修饰符：只处理需要覆盖默认的情况
    hi("@lsp.typemod.class.defaultLibrary",    { fg = p.yellow2 })
    hi("@lsp.typemod.type.defaultLibrary",     { fg = p.yellow2 })
    hi("@lsp.typemod.function.defaultLibrary", { fg = p.orange2 })
    hi("@lsp.typemod.variable.defaultLibrary", { fg = p.fg1 })
    hi("@lsp.typemod.variable.readonly",       { fg = p.fg1 })

    -- ── 语言级覆盖（对应 VSCode 的 language-specific token 规则）──────────────
    hi("@string.json",                    { fg = p.blue2 })

    hi("@keyword.function.python",        { fg = p.red2 })
    hi("@keyword.type.python",            { fg = p.red2 })
    hi("@keyword.coroutine.python",       { fg = p.red2 })
    hi("@keyword.import.python",          { fg = p.red2 })
    hi("@keyword.operator.python",        { fg = p.red2 })
    hi("@function.call.python",           { fg = p.blue2 })
    hi("@variable.builtin.python",        { fg = p.blue2 })
    hi("@module.python",                  { fg = p.yellow1 })
    hi("@module.builtin.python",          { fg = p.yellow1 })
    hi("@variable.member.python",         { fg = p.fg1 })
    hi("@lsp.type.property.python",       { fg = p.fg1 })
    hi("@lsp.type.namespace.python",      { fg = p.yellow1 })

    hi("@keyword.function.go",            { fg = p.red2 })
    hi("@keyword.type.go",                { fg = p.blue2 })
    hi("@type.go",                        { fg = p.fg1 })
    hi("@type.definition.go",             { fg = p.fg1 })
    hi("@lsp.type.type.go",               { fg = p.fg1 })
    hi("@lsp.type.struct.go",             { fg = p.fg1 })
    hi("@lsp.type.interface.go",          { fg = p.fg1 })
    hi("@lsp.type.typeParameter.go",      { fg = p.fg1 })

    hi("@type.builtin.c",                 { fg = p.orange2 })
    hi("@type.builtin.cpp",               { fg = p.orange2 })
    hi("@function.c",                     { fg = p.yellow2 })
    hi("@function.call.c",                { fg = p.yellow2 })
    hi("@function.cpp",                   { fg = p.yellow2 })
    hi("@function.call.cpp",              { fg = p.yellow2 })
    hi("@function.method.cpp",            { fg = p.yellow2 })
    hi("@function.method.call.cpp",       { fg = p.yellow2 })

    hi("@lsp.type.component",             { fg = p.orange2 })
    hi("@lsp.type.keyword.csharp",        { fg = p.orange2 })
    hi("@lsp.type.controlKeyword.csharp", { fg = p.red2 })
    hi("@lsp.type.method.csharp",         { fg = p.green2 })
    hi("@lsp.type.extensionMethod.csharp",{ fg = p.green2 })
    hi("@lsp.type.namespace.csharp",      { fg = p.green2 })
    hi("@lsp.type.variable.csharp",       { fg = p.aqua2 })

    -- ── LSP Diagnostics ──────────────────────────────────────────────────────
    hi("DiagnosticError",            { fg = p.red2 })
    hi("DiagnosticWarn",             { fg = p.yellow2 })
    hi("DiagnosticInfo",             { fg = p.blue2 })
    hi("DiagnosticHint",             { fg = p.aqua2 })
    hi("DiagnosticOk",               { fg = p.green2 })

    hi("DiagnosticVirtualTextError", { fg = p.red2,    bg = over(p.red2, 40), italic = italic })
    hi("DiagnosticVirtualTextWarn",  { fg = p.yellow2, bg = over(p.yellow2, 40), italic = italic })
    hi("DiagnosticVirtualTextInfo",  { fg = p.blue2,   bg = over(p.blue2, 40), italic = italic })
    hi("DiagnosticVirtualTextHint",  { fg = p.aqua2,   bg = over(p.aqua2, 40), italic = italic })

    hi("DiagnosticUnderlineError",   { undercurl = true, sp = p.red2 })
    hi("DiagnosticUnderlineWarn",    { undercurl = true, sp = p.yellow2 })
    hi("DiagnosticUnderlineInfo",    { undercurl = true, sp = p.blue2 })
    hi("DiagnosticUnderlineHint",    { undercurl = true, sp = p.aqua2 })

    hi("DiagnosticSignError",        { fg = p.red2 })
    hi("DiagnosticSignWarn",         { fg = p.yellow2 })
    hi("DiagnosticSignInfo",         { fg = p.blue2 })
    hi("DiagnosticSignHint",         { fg = p.aqua2 })

    hi("LspReferenceText",           { bg = hover_bg })
    hi("LspReferenceRead",           { bg = hover_bg })
    hi("LspReferenceWrite",          { bg = hover_bg })
    hi("LspInlayHint",               { fg = p.grey, bg = line_bg, italic = italic })
    hi("LspCodeLens",                { fg = over(p.fg4, 144), italic = italic })

    -- ── Telescope ────────────────────────────────────────────────────────────
    hi("TelescopeBorder",        { fg = p.bg1, bg = p.bg0 })
    hi("TelescopeNormal",        { fg = p.fg1, bg = p.bg0 })
    hi("TelescopePromptBorder",  { fg = p.aqua1, bg = p.bg1 })
    hi("TelescopePromptNormal",  { fg = p.fg1, bg = p.bg1 })
    hi("TelescopePromptPrefix",  { fg = p.orange2 })
    hi("TelescopeSelection",     { fg = p.fg1, bg = list_sel_bg, bold = true })
    hi("TelescopeSelectionCaret",{ fg = p.aqua1 })
    hi("TelescopeMatching",      { fg = p.aqua1, bold = true })
    hi("TelescopeResultsBorder", { fg = p.bg1, bg = p.bg0 })
    hi("TelescopePreviewBorder", { fg = p.bg1, bg = p.bg0 })

    -- ── GitSigns ─────────────────────────────────────────────────────────────
    hi("GitSignsAdd",      { fg = p.green2 })
    hi("GitSignsChange",   { fg = p.blue2 })
    hi("GitSignsDelete",   { fg = p.red2 })
    hi("GitSignsAddNr",    { fg = p.green2 })
    hi("GitSignsChangeNr", { fg = p.blue2 })
    hi("GitSignsDeleteNr", { fg = p.red2 })

    -- ── nvim-cmp ─────────────────────────────────────────────────────────────
    hi("CmpItemAbbr",           { fg = p.fg1 })
    hi("CmpItemAbbrMatch",      { fg = p.aqua1, bold = true })
    hi("CmpItemAbbrMatchFuzzy", { fg = p.aqua1 })
    hi("CmpItemKind",           { fg = p.blue2 })
    hi("CmpItemMenu",           { fg = p.grey })
end

return M
