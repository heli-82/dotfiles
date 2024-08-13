local M = {}

M.setup = function(opts)
	M.action = opts.action or "<C-b>"
	vim.api.nvim_create_user_command(
		"Bonk",
		M.bonk,
		{}
	)
	vim.keymap.set({ 'n' }, M.action, M.bonk)
	vim.keymap.set({ 'v' }, M.action, M.selected_bonk)
end

local c_pos = function()
	local position = vim.api.nvim_win_get_cursor(0)[1] - 1
	return position
end

local get_new_lines = function(count)
	local new_lines = {}
	for _ = 1, count do
		table.insert(new_lines, "")
	end
	return new_lines
end

M.set_lines_above = function(buffer, size, position)
	local empty_lines = 0
	local ind = position - 1
	while vim.api.nvim_buf_get_lines(buffer, ind, ind + 1, false)[1] == "" and ind >= 0 do
		empty_lines = empty_lines + 1
		ind = ind - 1
	end
	vim.api.nvim_buf_set_lines(buffer, position - empty_lines, position, false, get_new_lines(size))
end

M.set_lines_below = function(buffer, size, position)
	local empty_lines = 0
	local ind = position + 1
	while vim.api.nvim_buf_get_lines(buffer, ind, ind + 1, false)[1] == "" do
		empty_lines = empty_lines + 1
		ind = ind + 1
	end
	vim.api.nvim_buf_set_lines(buffer, position + 1, position + empty_lines + 1, false, get_new_lines(size))
end

M.selected_bonk = function()
	local count = vim.v.count1
	local buffer = vim.api.nvim_get_current_buf()
	local left_position = math.min(vim.fn.getpos("v")[2], vim.fn.getpos(".")[2])
	local right_position = math.max(vim.fn.getpos("v")[2], vim.fn.getpos(".")[2])
	M.set_lines_below(buffer, count, right_position - 1)
	M.set_lines_above(buffer, count, left_position - 1)
end

M.bonk = function()
	local count = vim.v.count1
	local position = c_pos()
	local buffer = vim.api.nvim_get_current_buf()
	M.set_lines_below(buffer, count, position)
	M.set_lines_above(buffer, count, position)
end

return M
