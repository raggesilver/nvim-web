local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    css = { "prettier" },
    scss = { "prettier" },
    html = { "prettier" },
    vue = { "prettier", "eslint_d" },
    javascript = { "prettier", "eslint_d" },
    javascriptreact = { "prettier", "eslint_d" },
    typescript = { "prettier", "eslint_d" },
    typescriptreact = { "prettier", "eslint_d" },
    json = { "prettier" },
    json5 = { "prettier" },
    jsonc = { "prettier" },
    yaml = { "prettier" },
    markdown = { "prettier" },
  },

  formatters = {
    prettier = {
      options = {
        ext_parsers = {
          vue = "vue",
        },
      },
    },
  },

  -- _after_save instead of _on_save makes conform run the formatter
  -- asynchronously after the file is saved.
  format_after_save = {
    lsp_format = "fallback",
    timeout_ms = 3000,
  },
}

return options
