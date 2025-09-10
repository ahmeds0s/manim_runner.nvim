local M = {}

local ts_utils = require("nvim-treesitter.ts_utils")
local Terminal = require("toggleterm.terminal").Terminal
M.project_root = nil

local function get_manim_root(file_path)
	-- Start at the directory of the file
	local dir = vim.fn.fnamemodify(file_path, ":h")

	-- Search upward for manim.cfg
	local cfg = vim.fs.find({ "manim.cfg" }, {
		upward = true,
		path = dir,
		stop = vim.loop.os_homedir(),
	})

	if #cfg == 0 then
		return nil
	end

	vim.notify("manim root dir detected")

	-- Return the directory containing manim.cfg
	return vim.fn.fnamemodify(cfg[1], ":h")
end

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
	if vim.bo.modified then
		vim.cmd("write")
		vim.notify("Saved current file", vim.log.levels.INFO)
	end

	local scene_name = get_scene_under_cursor()
	if scene_name then
		local file_path = vim.fn.expand("%:p")
		local file_name = vim.fn.expand("%:t:r")
		local project_root
		if M.project_root == nil then
			project_root = get_manim_root(file_path)
			M.project_root = project_root
		else
			project_root = M.project_root
		end

		if not project_root then
			vim.notify("Could not find manim.cfg", vim.log.levels.WARN)
			return
		end

		local video_path = string.format("%s/media/videos/%s/480p15/%s.mp4", project_root, file_name, scene_name)

		local cmd = string.format("manim -ql '%s' '%s' && mpv '%s'", file_path, scene_name, video_path)

		require("toggleterm.terminal").Terminal
			:new({
				cmd = cmd,
				hidden = false,
				direction = "float",
				close_on_exit = false,
				dir = project_root,
			})
			:toggle()
	else
		vim.notify("No Scene class found under cursor")
	end
end

return M
