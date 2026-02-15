require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", "<leader>fp", function()
  require("telescope.builtin").live_grep {
    prompt_title = "Live Grep in Current Folder",
    cwd = vim.fn.expand "%:p:h",
  }
end, { desc = "Find Files in CWD" })

-- Code actions
map("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "LSP Code Action" })

map("n", "<leader>lf", vim.diagnostic.open_float, {
  desc = "LSP open floating diagnostics",
})

map("n", "gR", "<cmd>Telescope lsp_references<cr>", {
  desc = "LSP Find references",
})

map("n", "gi", "<cmd>Telescope lsp_implementations<cr>", {
  desc = "LSP Find implementations",
})

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- Debugger and DAP UI
map("n", "<leader>dc", function()
  require("dap").continue()
end, { desc = "Debug Continue" })

-- Step over (next line, doesn't go into functions)
map("n", "<leader>d<Down>", function()
  require("dap").step_over()
end, { desc = "Debug Step Over" })

-- Step into (goes into function calls)
map("n", "<leader>d<Right>", function()
  require("dap").step_into()
end, { desc = "Debug Step Into" })

-- Step out (finish current function and return to caller)
map("n", "<leader>d<Up>", function()
  require("dap").step_out()
end, { desc = "Debug Step Out" })

-- Debugging & nvim-dap
map("n", "<leader>bp", function()
  require("dap").toggle_breakpoint()
end, { desc = "Debug Toggle Breakpoint" })

map("n", "<leader>bP", function()
  require("dap").set_breakpoint(vim.fn.input "Breakpoint condition: ")
end, { desc = "Debug Set Breakpoint Condition" })

map("n", "<leader>dr", function()
  require("dap").continue()
end, { desc = "Debug Run" })

map("n", "<leader>du", function()
  require("dapui").toggle()
end, { desc = "Debug Toggle UI" })

-- Neotest mappings
map("n", "<leader>tt", function()
  require("neotest").run.run()
end, { desc = "Test Run Nearest" })

map("n", "<leader>tf", function()
  require("neotest").run.run(vim.fn.expand "%")
end, { desc = "Test Run File" })

map("n", "<leader>ts", function()
  require("neotest").summary.toggle()
end, { desc = "Test Toggle Summary" })

map("n", "<leader>to", function()
  require("neotest").output.open { enter = true }
end, { desc = "Test Show Output" })

map("n", "<leader>td", function()
  require("neotest").run.run { strategy = "dap" }
end, { desc = "Test Debug Nearest" })

if vim.g.neovide then
  map("i", "<D-s>", "<ESC>:w<CR>") -- Save
  map("n", "<D-s>", ":w<CR>") -- Save
  map("v", "<D-c>", '"+y') -- Copy
  map("n", "<D-v>", '"+P') -- Paste normal mode
  map("v", "<D-v>", '"+P') -- Paste visual mode
  map("c", "<D-v>", "<C-R>+") -- Paste command mode
  map("i", "<D-v>", '<ESC>l"+Pli') -- Paste insert mode

  map("n", "<D-a>", "gg<S-v>G") -- Select all
  map("i", "<D-a>", "<ESC>gg<S-v>G") -- Select all insert mode

  map("t", "<D-v>", "<C-\\><C-n>pa")

  map("i", "<D-i>", function()
    vim.lsp.completion.get()
  end, {
    desc = "LSP Signature Help",
  })
end
