-- Load NvChad defaults
require("nvchad.configs.lspconfig").defaults()

local nvlsp = require "nvchad.configs.lspconfig"
-- Define LSP servers
local servers = { "html", "cssls" }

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

vim.filetype.add {
  pattern = {
    [".*%.blade%.php"] = "blade",
  },
}

vim.diagnostic.config {
  virtual_text = true, -- inline text
  signs = true, -- gutter signs
  underline = true, -- underline error
  update_in_insert = false,
}
