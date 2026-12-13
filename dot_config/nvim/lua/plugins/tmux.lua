-- Seamless split/pane navigation with ctrl+hjkl.
-- Inside rex: wincmd, handing off to `rex focus` at a split edge.
-- Inside herdr: vim-herdr-navigation (vim-aware passthrough, falls back to
-- tmux/wincmd on its own). Otherwise: plain vim-tmux-navigator mappings.
local function is_set(value)
	return value ~= nil and value ~= ""
end

-- tmux or herdr running in a rex pane is the nearer multiplexer, so it wins.
local function rex_is_nearest_multiplexer()
	local inside_nested_multiplexer = is_set(vim.env.TMUX) or is_set(vim.env.HERDR_PANE_ID)
	return is_set(vim.env.REX_BLOCK) and not inside_nested_multiplexer
end

local function rex_binary()
	if is_set(vim.env.REX_BIN_DIR) then
		return vim.env.REX_BIN_DIR .. "/rex"
	end
	return "rex"
end

local function rex_navigate(wincmd_key, direction)
	local window_before = vim.api.nvim_get_current_win()
	vim.cmd("wincmd " .. wincmd_key)
	local moved_within_nvim = vim.api.nvim_get_current_win() ~= window_before
	if moved_within_nvim then
		return
	end
	vim.system({ rex_binary(), "focus", direction })
end

local function map_rex_navigation()
	local directions = { h = "left", j = "down", k = "up", l = "right" }
	for wincmd_key, direction in pairs(directions) do
		vim.keymap.set("n", "<c-" .. wincmd_key .. ">", function()
			rex_navigate(wincmd_key, direction)
		end, { silent = true, desc = "Navigate " .. direction .. " (vim/rex)" })
	end
end

local function herdr_nav_file()
	local pattern = "~/.config/herdr/plugins/github/vim-herdr-navigation-*/editor/nvim.lua"
	local matches = vim.fn.glob(pattern, true, true)
	return matches[1]
end

return {
	"christoomey/vim-tmux-navigator",
	lazy = false,
	init = function()
		vim.g.tmux_navigator_no_mappings = 1
	end,
	config = function()
		if rex_is_nearest_multiplexer() then
			map_rex_navigation()
			return
		end
		local nav_file = herdr_nav_file()
		if nav_file then
			dofile(nav_file)
			return
		end
		local map = vim.keymap.set
		map("n", "<c-h>", "<cmd>TmuxNavigateLeft<cr>")
		map("n", "<c-j>", "<cmd>TmuxNavigateDown<cr>")
		map("n", "<c-k>", "<cmd>TmuxNavigateUp<cr>")
		map("n", "<c-l>", "<cmd>TmuxNavigateRight<cr>")
		map("n", "<c-\\>", "<cmd>TmuxNavigatePrevious<cr>")
	end,
}
