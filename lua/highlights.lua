-- Custom highlight groups
local M = {}

M.override = {
  -- Copilot statusline highlights - linked to theme colors
  St_Copilot = {
    link = "St_LspStatus", -- Use LSP status color (green when active)
  },
  St_CopilotInactive = {
    link = "St_Sep", -- Use separator color (gray/muted)
  },
  St_CopilotLoading = {
    link = "St_LspProgress", -- Use LSP progress color (yellow/orange when loading)
  },
}

return M
