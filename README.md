# manim-runner.nvim

A Neovim plugin to run and preview [manim](https://github.com/3b1b/manim) scenes directly from the editor.

## Requirements

- [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)
- [toggleterm.nvim](https://github.com/akinsho/toggleterm.nvim)

## Installation

### Lazy.nvim

```lua
return {
    "ahmeds0s/manim_runner.nvim",
    dependencies = {
        "nvim-treesitter/nvim-treesitter",
        "akinsho/toggleterm.nvim",
    },
    keys = {
        {
            "<localleader>cm",
            function()
                require("manim.render").render_scene()
            end,
            desc = "Render manim scene under cursor",
        },
    },
}

