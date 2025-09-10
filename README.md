# manim.nvim

A Neovim plugin to run and preview [manim](https://github.com/3b1b/manim) scenes directly from the editor.

## Requirements
- [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)
- [toggleterm.nvim](https://github.com/akinsho/toggleterm.nvim)
- [manim](https://docs.manim.community/) installed
- [mpv](https://mpv.io/) for video playback

## Installation

### Lazy.nvim
```lua
{
  "yourname/manim.nvim",
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "akinsho/toggleterm.nvim",
  },
  config = function()
    require("manim").setup({
      keymap = "<leader>mm", -- optional custom keymap
    })
  end,
}
