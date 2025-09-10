
local M = {} 

local ts_utils = require("nvim-treesitter.ts_utils")
local Terminal = require("toggleterm.terminal").Terminal

local function get_scene_under_cursor()
    local node = ts_utils.get_node_at_cursor()
    while node do
        if node:type() == "class_definition" then
            local name_node = node:field("name")[1]
            if name_node then
                local class_name = vim.treesitter.get_node_text(name_node, 0)
                return class_name
            end
        end
        node = node:parent()
    end
    return nil
end


function M.render_scene()

    local scene = get_scene_under_cursor()
    if scene then
        local file_path = vim.fn.expand("%:p")
        local dir_name = vim.fn.expand("%:p:h")
        local file_name = vim.fn.expand("%:t:r")

        local video_path = string.format("%s/media/videos/%s/480p15/%s.mp4", dir_name, file_name, scene)

        local cmd = string.format("manim -ql '%s' '%s' && mpv '%s'", file_path, scene, video_path)

        require("toggleterm.terminal").Terminal
        :new({
            cmd = cmd,
            hidden = false,
            direction = "float",
            close_on_exit = false,
        })
        :toggle()
    else
        print("No Scene class found under cursor")
    end

end


return M
