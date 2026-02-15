local M = {}

-- Copilot icons
local icons = {
	enabled = "", -- Copilot enabled (robot icon)
	disabled = "", -- Copilot disabled (x-circle icon)
	warning = "", -- Warning state
	loading = { "", "󰪞", "󰪟", "󰪠", "󰪢", "󰪣", "󰪤", "󰪥" }, -- Spinner frames
}

local spinner_index = 1
local last_update = 0

M.copilot = function()
	-- Check if Copilot is loaded
	if not vim.g.loaded_copilot then
		return ""
	end

	-- Get Copilot LSP client
	local clients = vim.lsp.get_clients({ name = "GitHub Copilot" })

	if #clients == 0 then
		-- Copilot not running
		return "%#St_CopilotInactive#" .. icons.disabled .. " "
	end

	-- Check if there are pending requests (loading state)
	local client = clients[1]
	local has_pending = false

	if client and client.requests then
		for _, req in pairs(client.requests) do
			if req.type == "pending" then
				has_pending = true
				break
			end
		end
	end

	if has_pending then
		-- Show loading spinner
		local now = vim.loop.now()
		if now - last_update > 100 then -- Update every 100ms
			spinner_index = (spinner_index % #icons.loading) + 1
			last_update = now
		end
		return "%#St_CopilotLoading#" .. icons.loading[spinner_index] .. " "
	end

	-- Copilot is active and ready
	return "%#St_Copilot#" .. icons.enabled .. " "
end

return M
