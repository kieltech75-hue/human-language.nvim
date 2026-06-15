# human-language.nvim

[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE) [![Neovim](https://img.shields.io/badge/Neovim-0.8%2B-brightgreen.svg)](https://neovim.io/)

A minimal Neovim adapter for the Human language server.

## Features

- registers the `human` filetype for `.hm` files
- configures `nvim-lspconfig` to launch `python -m human_language.lsp_server`
- adds basic LSP keybindings for `go to definition` and `hover`

## Installation

Install this repository with your Neovim plugin manager.

### lazy.nvim

```lua
{
  'your-user/human-language.nvim',
  config = function()
    require('human_lsp').setup()
  end,
}
```

### packer.nvim

```lua
use {
  'your-user/human-language.nvim',
  config = function()
    require('human_lsp').setup()
  end,
}
```

### Manual install

Copy the `platform-support/neovim-plugin` folder to your Neovim runtime path.

## Configuration

By default the plugin sets up `lspconfig.human` with:

```lua
cmd = { 'python', '-m', 'human_language.lsp_server' }
```

If you need a custom Python path, override it:

```lua
require('human_lsp').setup({
  cmd = { '/path/to/python', '-m', 'human_language.lsp_server' },
})
```

## Usage

Open a `.hm` file and the plugin will register the filetype as `human`.

Then Neovim will start the Human LSP server through `nvim-lspconfig`.

## Requirements

- Neovim 0.8+
- `nvim-lspconfig`
- Python installed with access to the `human_language` package

## Recommended repo name

Use a repository name like `human-language.nvim`.

That makes the plugin easy to find and install, for example:

```lua
use {
  'your-user/human-language.nvim',
}
```
