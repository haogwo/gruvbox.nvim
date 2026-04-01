# gruvbox.nvim

A Neovim colorscheme with 6 Gruvbox variants, supporting Treesitter and LSP semantic highlighting.

> Ported from [jdinhify/vscode-theme-gruvbox](https://github.com/jdinhify/vscode-theme-gruvbox) and generated with the help of AI.

## Variants

| Name | Background |
|------|-----------|
| `gruvbox-dark-hard`   | `#1d2021` |
| `gruvbox-dark-medium` | `#282828` |
| `gruvbox-dark-soft`   | `#32302f` |
| `gruvbox-light-hard`   | `#f9f5d7` |
| `gruvbox-light-medium` | `#fbf1c7` |
| `gruvbox-light-soft`   | `#f2e5bc` |

## Installation

Using [lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
  "haogwo/gruvbox.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("gruvbox").setup({
      variant     = "dark-hard", -- default variant
      italics     = true,
      transparent = false,
    })
    vim.cmd.colorscheme("gruvbox-dark-hard")
  end,
}
```

## Usage

Switch variants at runtime:

```vim
:colorscheme gruvbox-dark-hard
:colorscheme gruvbox-dark-medium
:colorscheme gruvbox-dark-soft
:colorscheme gruvbox-light-hard
:colorscheme gruvbox-light-medium
:colorscheme gruvbox-light-soft
```

## Supported Highlights

- **Base syntax** — standard Vim highlight groups
- **Treesitter** — `@keyword`, `@string`, `@function`, `@type`, `@variable`, `@markup`, `@diff`, and more
- **LSP Semantic Tokens** — `@lsp.type.*` and `@lsp.typemod.*`
- **LSP Diagnostics** — errors, warnings, hints with virtual text and underline
- **Plugins** — Telescope, GitSigns, nvim-cmp
- **Terminal colors** — `vim.g.terminal_color_0` – `terminal_color_15`
