require("nvchad.configs.lspconfig").defaults()

local configs = require("nvchad.configs.lspconfig")

-- Vue TypeScript plugin configuration for vtsls
local vue_language_server_path = vim.fn.stdpath("data")
	.. "/mason/packages/vue-language-server/node_modules/@vue/language-server"

local servers = {
	html = {},

	cssls = {
		settings = {
			css = {
				lint = {
					unknownAtRules = "ignore",
				},
			},
		},
	},

	tailwindcss = {
		filetypes = {
			"html",
			"css",
			"scss",
			"javascript",
			"javascriptreact",
			"typescript",
			"typescriptreact",
			"vue",
		},
		settings = {
			tailwindCSS = {
				experimental = {
					classRegex = {
						{ "cva\\(([^)]*)\\)", "[\"'`]([^\"'`]*).*?[\"'`]" },
						{ "cx\\(([^)]*)\\)", "(?:'|\"|`)([^']*)(?:'|\"|`)" },
					},
				},
			},
		},
	},

	eslint = {},

	emmet_language_server = {
		filetypes = {
			"css",
			"html",
			-- "javascript",
			"javascriptreact",
			-- "typescript",
			"typescriptreact",
			"vue",
		},
	},

	vtsls = {
		settings = {
			vtsls = {
				tsserver = {
					globalPlugins = {
						{
							name = "@vue/typescript-plugin",
							location = vue_language_server_path,
							languages = { "vue" },
							configNamespace = "typescript",
						},
					},
				},
			},
			typescript = {
				suggest = {
					completeFunctionCalls = true,
				},
				inlayHints = {
					parameterNames = { enabled = "literals" },
					parameterTypes = { enabled = true },
					variableTypes = { enabled = true },
					propertyDeclarationTypes = { enabled = true },
					functionLikeReturnTypes = { enabled = true },
					enumMemberValues = { enabled = true },
				},
			},
			javascript = {
				suggest = {
					completeFunctionCalls = true,
				},
				inlayHints = {
					parameterNames = { enabled = "literals" },
					parameterTypes = { enabled = true },
					variableTypes = { enabled = true },
					propertyDeclarationTypes = { enabled = true },
					functionLikeReturnTypes = { enabled = true },
					enumMemberValues = { enabled = true },
				},
			},
		},
		filetypes = {
			"javascript",
			"javascriptreact",
			"typescript",
			"typescriptreact",
			"vue",
		},
	},

	vue_ls = {},

	-- vue_ls = {
	-- 	-- DISABLED: Using vtsls takeover mode for Nuxt projects
	-- 	init_options = {
	-- 		vue = {
	-- 			hybridMode = true,
	-- 		},
	-- 	},
	-- },

	jsonls = {
		settings = {
			json = {
				schemas = require("schemastore").json.schemas(),
				validate = { enable = true },
			},
		},
		filetypes = { "json", "json5", "jsonc" },
	},

	yamlls = {
		settings = {
			yaml = {
				schemaStore = {
					enable = false,
					url = "",
				},
				schemas = require("schemastore").yaml.schemas(),
			},
		},
	},
}

for name, opts in pairs(servers) do
	-- opts.on_init = opts.on_init or configs.on_init
	-- opts.on_attach = opts.on_attach or configs.on_attach
	-- opts.capabilities = opts.capabilities or configs.capabilities
	--
	-- opts.capabilities.textDocument.foldingRange = {
	-- 	dynamicRegistration = false,
	-- 	lineFoldingOnly = true,
	-- }
	--
	-- vim.lsp.config[name] = opts
	vim.lsp.config(name, opts)
	vim.lsp.enable(name)
end
