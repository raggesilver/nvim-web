local dap = require "dap"

-- vscode-js-debug adapter setup
dap.adapters["pwa-node"] = {
  type = "server",
  host = "localhost",
  port = "${port}",
  executable = {
    command = "node",
    args = {
      vim.fn.stdpath "data" .. "/mason/packages/js-debug-adapter/js-debug/src/dapDebugServer.js",
      "${port}",
    },
  },
}

-- Chrome/Edge adapter
dap.adapters["pwa-chrome"] = {
  type = "server",
  host = "localhost",
  port = "${port}",
  executable = {
    command = "node",
    args = {
      vim.fn.stdpath "data" .. "/mason/packages/js-debug-adapter/js-debug/src/dapDebugServer.js",
      "${port}",
    },
  },
}

-- Configurations for JavaScript/TypeScript
for _, language in ipairs { "typescript", "javascript", "typescriptreact", "javascriptreact" } do
  dap.configurations[language] = {
    -- Node.js debugging
    {
      type = "pwa-node",
      request = "launch",
      name = "Launch Node.js Program",
      program = "${file}",
      cwd = "${workspaceFolder}",
      sourceMaps = true,
      protocol = "inspector",
      console = "integratedTerminal",
    },
    {
      type = "pwa-node",
      request = "attach",
      name = "Attach to Node Process",
      processId = require("dap.utils").pick_process,
      cwd = "${workspaceFolder}",
      sourceMaps = true,
      protocol = "inspector",
    },
    -- Browser debugging (Chrome/Edge)
    {
      type = "pwa-chrome",
      request = "launch",
      name = "Launch Chrome",
      url = "http://localhost:3000",
      webRoot = "${workspaceFolder}",
      sourceMaps = true,
      protocol = "inspector",
      userDataDir = false,
    },
    {
      type = "pwa-chrome",
      request = "attach",
      name = "Attach to Chrome",
      port = 9222,
      webRoot = "${workspaceFolder}",
      sourceMaps = true,
      protocol = "inspector",
    },
    -- Vitest debugging
    {
      type = "pwa-node",
      request = "launch",
      name = "Debug Vitest Tests",
      runtimeExecutable = "npm",
      runtimeArgs = { "run", "test" },
      rootPath = "${workspaceFolder}",
      cwd = "${workspaceFolder}",
      console = "integratedTerminal",
      internalConsoleOptions = "neverOpen",
    },
  }
end

-- Vue.js specific configuration
dap.configurations.vue = {
  {
    type = "pwa-chrome",
    request = "launch",
    name = "Launch Vue App (Chrome)",
    url = "http://localhost:3000",
    webRoot = "${workspaceFolder}",
    sourceMaps = true,
    protocol = "inspector",
    userDataDir = false,
  },
  {
    type = "pwa-node",
    request = "launch",
    name = "Debug Nuxt SSR",
    runtimeExecutable = "npm",
    runtimeArgs = { "run", "dev" },
    rootPath = "${workspaceFolder}",
    cwd = "${workspaceFolder}",
    console = "integratedTerminal",
    internalConsoleOptions = "neverOpen",
  },
}
