require "nvchad.autocmds"

-- Refresh statusline periodically for Copilot spinner animation
local timer = vim.loop.new_timer()
timer:start(0, 100, vim.schedule_wrap(function()
  vim.cmd("redrawstatus")
end))
