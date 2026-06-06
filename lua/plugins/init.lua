local function is_in_start_tag()
	local node = vim.treesitter.get_node()
	if not node then
		return false
	end
	local node_to_check = { "start_tag", "self_closing_tag", "directive_attribute" }
	return vim.tbl_contains(node_to_check, node:type())
end

return {
	{
		"stevearc/conform.nvim",
		event = "BufWritePre",
		opts = require("configs.conform"),
	},

	{
		"nvim-telescope/telescope.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = {
			defaults = {
				winblend = 20, -- make telescope window transparent
				mappings = {
					i = {
						["<D-v>"] = function()
							vim.fn.feedkeys(vim.fn.getreg("+"), "n")
						end,
					},
				},
			},
		},
	},

	{
		"hrsh7th/nvim-cmp",
		event = "InsertEnter",
		opts = {
			sources = {
				{
					name = "nvim_lsp",
					entry_filter = function(entry, ctx)
						-- Use a buffer-local variable to cache the result of the Treesitter check
						local bufnr = ctx.bufnr
						local cached_is_in_start_tag = vim.b[bufnr]._vue_ts_cached_is_in_start_tag
						if cached_is_in_start_tag == nil then
							vim.b[bufnr]._vue_ts_cached_is_in_start_tag = is_in_start_tag()
						end
						-- If not in start tag, return true
						if vim.b[bufnr]._vue_ts_cached_is_in_start_tag == false then
							return true
						end
						-- rest of the code
					end,
				},
				{ name = "luasnip" },
				{ name = "buffer" },
				{ name = "nvim_lua" },
				{ name = "async_path" },
			},
		},
	},
	{
		"nvim-tree/nvim-tree.lua",
		opts = {
			renderer = {
				group_empty = true, -- group empty folders
				icons = {
					show = {
						git = false,
					},
				},
			},
		},
	},

	{
		"neovim/nvim-lspconfig",
		config = function()
			require("configs.lspconfig")
		end,
		opts = {
			inlay_hints = {
				enabled = true,
			},
		},
	},

	{
		"nvim-treesitter/nvim-treesitter",
		opts = {
			ensure_installed = {
				-- defaults
				"vim",
				"vimdoc",
				"lua",

				-- web dev
				"html",
				"css",
				"scss",
				"javascript",
				"typescript",
				"tsx",
				"jsdoc",
				"vue",
				"json",
				"json5",
				"jsonc",
				"yaml",
				"toml",
				"markdown",
				"markdown_inline",
				"diff",
			},
		},
	},

	{
		"loctvl842/monokai-pro.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			require("monokai-pro").setup()
		end,
	},

	{
		-- This plugin works with jsonls to add schemas for all popular config files
		"b0o/SchemaStore.nvim",
		lazy = false,
	},

	{
		-- Copilot plugin
		"github/copilot.vim",
		event = "InsertEnter",
	},

	{
		"CopilotC-Nvim/CopilotChat.nvim",
		event = "VeryLazy",
		dependencies = {
			{ "nvim-lua/plenary.nvim", branch = "master" },
		},
		build = "make tiktoken",
		opts = {},
	},

	{
		-- LazyGit plugin
		"kdheepak/lazygit.nvim",
		cmd = {
			"LazyGit",
			"LazyGitConfig",
			"LazyGitCurrentFile",
			"LazyGitFilter",
			"LazyGitFilterCurrentFile",
		},
		dependencies = {
			"nvim-lua/plenary.nvim",
		},
		keys = {
			{ "<leader>lg", "<cmd>LazyGit<cr>", desc = "LazyGit" },
		},
		event = "VeryLazy",
	},

	{
		"sindrets/diffview.nvim",
		event = "VeryLazy",
	},

	{
		"JoosepAlviste/nvim-ts-context-commentstring",
		opts = {
			enable_autocmd = false,
		},
	},
	{
		"numToStr/Comment.nvim",
		-- lazy = false,
		event = "BufEnter",
		dependencies = "JoosepAlviste/nvim-ts-context-commentstring",
		config = function()
			require("Comment").setup({
				pre_hook = require("ts_context_commentstring.integrations.comment_nvim").create_pre_hook(),
			})
		end,
	},

	{
		"kevinhwang91/nvim-ufo",
		dependencies = "kevinhwang91/promise-async",
		event = "BufRead",
		config = function()
			vim.o.foldlevel = 99
			vim.o.foldlevelstart = 99
			vim.o.foldenable = true
			vim.o.fillchars = "eob: ,fold: ,foldopen:▾,foldsep: ,foldclose:▸"
			require("ufo").setup({
				close_fold_kinds_for_ft = {
					default = {
						"imports",
						"import_statement",
					},
				},
				provider_selector = function()
					return { "treesitter", "indent" }
				end,
			})
		end,
	},

	{
		-- Vue goto definition plugin to skip components.d.ts
		"catgoose/vue-goto-definition.nvim",
		event = "BufRead",
		opts = {
			filters = {
				auto_imports = true,
				auto_components = true,
				import_same = true,
				declaration = true,
				duplicate_filename = true,
			},
		},
	},

	{
		-- Debug Framework
		"mfussenegger/nvim-dap",
		dependencies = {
			"rcarriga/nvim-dap-ui",
		},
	},

	{
		-- UI for debugging
		"rcarriga/nvim-dap-ui",
		dependencies = {
			"mfussenegger/nvim-dap",
			"nvim-neotest/nvim-nio",
		},
		event = "VeryLazy",
		config = function()
			local dap = require("dap")
			local dapui = require("dapui")
			dapui.setup()
			dap.listeners.after.event_initialized["dapui_config"] = function()
				dapui.open()
			end
			dap.listeners.before.event_terminated["dapui_config"] = function()
				dapui.close()
			end
			dap.listeners.before.event_exited["dapui_config"] = function()
				dapui.close()
			end

			-- JavaScript/TypeScript debugging setup
			require("configs.dap-js")
		end,
	},

	{
		-- Testing framework
		"nvim-neotest/neotest",
		event = "VeryLazy",
		dependencies = {
			"nvim-neotest/nvim-nio",
			"nvim-lua/plenary.nvim",
			"antoinemadec/FixCursorHold.nvim",
			"nvim-treesitter/nvim-treesitter",
			-- Vitest adapter
			"marilari88/neotest-vitest",
			-- Playwright adapter
			"thenbe/neotest-playwright",
		},
		config = function()
			require("neotest").setup({
				adapters = {
					require("neotest-vitest")({
						filter_dir = function(name)
							return name ~= "node_modules"
						end,
					}),
					require("neotest-playwright").adapter({
						options = {
							persist_project_selection = true,
							enable_dynamic_test_discovery = true,
						},
					}),
				},
			})
		end,
	},
}
