-- Load NvChad defaults
require("nvchad.configs.lspconfig").defaults()

local nvlsp = require "nvchad.configs.lspconfig"
-- Define LSP servers
local servers = { "html", "cssls", "ts_ls", "volar", "tailwindcss" }

-- Setup each LSP using new API
for _, lsp in ipairs(servers) do
  vim.lsp.config(lsp, {
    on_attach = nvlsp.on_attach,
    on_init = nvlsp.on_init,
    capabilities = nvlsp.capabilities,
  })
end

vim.lsp.config("intelephense", {
  on_attach = nvlsp.on_attach,
  on_init = nvlsp.on_init,
  capabilities = nvlsp.capabilities,
  root_dir = vim.fs.root(0, { "composer.json", "artisan", ".git" }),
})

vim.lsp.config("gopls", {
  on_attach = nvlsp.on_attach,
  on_init = nvlsp.on_init,
  capabilities = nvlsp.capabilities,
  settings = {
    gopls = {
      gofumpt = true,
      usePlaceholders = true,
      completeUnimported = true,
      staticcheck = true,
      analyses = {
        nilness = true,
        unusedparams = true,
      },
      hints = {
        assignVariableTypes = true,
        parameterNames = true,
      },
    },
  },
})

vim.lsp.config("dcpls", {
  on_attach = nvlsp.on_attach,
  on_init = nvlsp.on_init,
  capabilities = nvlsp.capabilities,
  cmd = { "dart", "language-server", "--protocol=lsp" },
  filetypes = { "dart" },
  root_dir = vim.fs.root(0, { "pubspec.yaml", ".git" }),
  settings = {
    dart = {
      completeFunctionCalls = true,
      showTodos = true,
    },
  },
})

vim.filetype.add {
  pattern = {
    [".*%.blade%.php"] = "blade",
  },
  extension = {
    dart = "dart",
  },
}

vim.diagnostic.config {
  virtual_text = false, -- inline text
  signs = true, -- gutter signs
  underline = true, -- underline error
  update_in_insert = false,
}
