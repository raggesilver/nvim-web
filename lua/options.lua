require "nvchad.options"

-- add yours here!

vim.g.nvim_tree_group_empty = true

local o = vim.o

o.colorcolumn = "80" -- add a color column at 80 chars
o.exrc = true

o.backup = false
o.writebackup = false
o.swapfile = false

o.title = true
o.titlestring = "%t"

o.mousescroll = "hor:0" -- Disable horizontal scrolling

o.list = true
-- Trailing whitespace and newline only
o.listchars = "trail:·,eol:¬"

-- Load terminal theme every time a terminal is opened
vim.api.nvim_create_autocmd("TermOpen", {
  callback = function()
    dofile(vim.g.base46_cache .. "term")
  end,
})

if vim.g.neovide then
  -- Put anything you want to happen only in Neovide here
  o.guifont = "ZedMono NF Extd:h13"

  vim.g.neovide_show_border = true
  vim.g.neovide_cursor_smooth_blink = true

  vim.g.neovide_floating_blur_amount_x = 8.0
  vim.g.neovide_floating_blur_amount_y = 8.0

  vim.g.neovide_floating_shadow = true
  vim.g.neovide_floating_z_height = 10
  vim.g.neovide_light_angle_degrees = 45
  vim.g.neovide_light_radius = 5

  vim.g.neovide_floating_corner_radius = 0.3

  o.pumblend = 20
  o.winblend = 20

  vim.g.neovide_opacity = 1
  vim.g.neovide_window_blurred = true
end

-- DAP colors and icons
vim.fn.sign_define("DapBreakpoint", {
  text = "●",
  texthl = "DiagnosticError",
  linehl = "",
  numhl = "",
})

vim.fn.sign_define("DapBreakpointCondition", {
  text = "◆",
  texthl = "DiagnosticWarn",
  linehl = "",
  numhl = "",
})

vim.fn.sign_define("DapBreakpointRejected", {
  text = "○",
  texthl = "DiagnosticHint",
  linehl = "",
  numhl = "",
})

vim.fn.sign_define("DapStopped", {
  text = "→",
  texthl = "DiagnosticInfo",
  linehl = "CursorLine",
  numhl = "",
})

vim.fn.sign_define("DapLogPoint", {
  text = "◎",
  texthl = "DiagnosticInfo",
  linehl = "",
  numhl = "",
})

-- Enable right-click popup menu
o.mousemodel = "popup_setpos"

-- Add custom popup menu items
vim.cmd [[
  nnoremenu PopUp.-1-                     <Nop>
  nnoremenu PopUp.Toggle\ Breakpoint      <Cmd>lua require('dap').toggle_breakpoint()<CR>
  nnoremenu PopUp.Debug\ Continue         <Cmd>lua require('dap').continue()<CR>
]]
