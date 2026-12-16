-- Colours copied from Rex's built-in themes, so nvim matches the terminal.
-- Source: /Applications/Rex.app/Contents/Resources/
--   SuperUI_SuperDesignTokens.bundle/Contents/Resources/themes.json
-- Rex picks the theme from `defaults read com.superlogical.rex`
-- (Workspace.darkThemeID / Workspace.lightThemeID). Rex has no orange, so
-- base09 borrows a neighbouring ANSI colour.
local rex_palettes = {
	-- abyssal-trench
	dark = {
		base00 = "#06101a", -- background
		base01 = "#0e1621", -- surfaceSubtle
		base02 = "#143349", -- selectionBackground
		base03 = "#5d6b77", -- contentTertiary
		base04 = "#798894", -- contentSecondary
		base05 = "#b8cdd9", -- foreground
		base06 = "#dcebf3", -- selectionForeground
		base07 = "#dcebf3", -- ansi 15
		base08 = "#e26a6a", -- ansi 1
		base09 = "#f18787", -- ansi 9
		base0A = "#d4b25e", -- ansi 3
		base0B = "#52c79a", -- ansi 2
		base0C = "#3fbdc9", -- ansi 6
		base0D = "#6dabdd", -- ansi 12
		base0E = "#ab95dc", -- ansi 13
		base0F = "#9db4c2", -- ansi 7
	},
	-- merino-light
	light = {
		base00 = "#ffffff", -- background
		base01 = "#f6f7f9", -- canvas
		base02 = "#d1d2d5", -- stroke
		base03 = "#878a8d", -- contentTertiary
		base04 = "#6a6d71", -- contentSecondary
		base05 = "#1f2328", -- foreground
		base06 = "#24292f", -- ansi 0
		base07 = "#24292f", -- ansi 0
		base08 = "#cf222e", -- ansi 1
		base09 = "#c47a00", -- ansi 11
		base0A = "#9d5c00", -- ansi 3
		base0B = "#116329", -- ansi 2
		base0C = "#1b7c83", -- ansi 6
		base0D = "#0969da", -- ansi 4
		base0E = "#8250df", -- ansi 5
		base0F = "#57606a", -- ansi 8
	},
}

-- mini.base16 colours warnings with base0E (purple); Rex uses yellow.
local function use_yellow_warnings(palette)
	vim.api.nvim_set_hl(0, "DiagnosticWarn", { fg = palette.base0A })
	vim.api.nvim_set_hl(0, "DiagnosticFloatingWarn", { fg = palette.base0A, bg = palette.base01 })
	vim.api.nvim_set_hl(0, "DiagnosticUnderlineWarn", { sp = palette.base0A, underline = true })
end

local function apply_rex_theme()
	local palette = rex_palettes[vim.o.background]
	require("mini.base16").setup({ palette = palette })
	vim.g.colors_name = "rex"
	use_yellow_warnings(palette)
end

return {
	"echasnovski/mini.base16",
	version = false,
	lazy = false,
	priority = 1000,
	config = function()
		apply_rex_theme()
		-- nvim detects the terminal background after startup, and again when
		-- Rex switches between its light and dark themes.
		vim.api.nvim_create_autocmd("OptionSet", {
			pattern = "background",
			callback = apply_rex_theme,
		})
	end,
}
