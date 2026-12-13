return {
	{
		"nvim-lualine/lualine.nvim",
		dependencies = {
			"echasnovski/mini.base16",
			"nvim-tree/nvim-web-devicons",
		},
		opts = {
			options = {
				-- Derives its colours from the active highlight groups (see theme.lua).
				theme = "auto",
			},
		},
	},
}
