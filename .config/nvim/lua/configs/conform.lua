local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    css = { "biome", "prettier", stop_after_first = true },
    python = { "isort", "black" },
    rust = { "rustfmt", lsp_format = "fallback" },
    html = { "prettier" },

    javascript = { "biome" },
    typescript = { "biome" },
    javascriptreact = { "biome" },
    typescriptreact = { "biome" },
    vue = { "prettier" },

    json = { "biome", "prettier", "jq" },
    jsonc = { "biome" },
    -- Backend & System
    php = { "php_cs_fixer" },
    go = { "gofumpt", "goimports", "golines" },
    ["c"] = { "clang-format" },
    ["cpp"] = { "clang-format" },

    -- Mobile & JVM
    java = { "google-java-format" },
    kotlin = { "ktlint" },
    dart = { "dart_format" },
    -- Blockchain
    solidity = { "forge_fmt" },
  },

  format_on_save = {
    --   -- These options will be passed to conform.format()
    timeout_ms = 500,
    lsp_fallback = true,
  },
}

return options
