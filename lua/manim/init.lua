local M = {}

function M.setup(opts)
  opts = opts or {}
  vim.keymap.set("n", opts.keymap or "<leader>mm",
    require("manim.render").render_scene,
    { noremap = true, silent = true, desc = "Render manim scene under cursor" })
end

return M
