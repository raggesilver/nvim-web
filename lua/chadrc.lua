-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

---@type ChadrcConfig
local M = {}

M.ui = {
	telescope = {
		style = "bordered",
	},
	cmp = {
		style = "default",
		icons = true,
		icons_left = true,
	},
	statusline = {
		theme = "minimal",
		separator_style = "round",
		order = {
			"mode",
			"file",
			"git",
			"%=",
			"lsp_msg",
			"%=",
			"diagnostics",
			"copilot",
			"lsp",
			"cursor",
		},
		modules = {
			copilot = function()
				return require("statusline.copilot").copilot()
			end,
		},
	},
}

M.base46 = {
	theme = "monokai-pro-light",
	transparency = false,
	hl_override = require("highlights").override,
}

M.lsp = {
	signature = true,
}

M.colorify = {
	enabled = false,
}

return M
