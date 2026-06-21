return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      ensure_installed = {
        "bash",
        "cpp",
        "cmake",
        "c",
        "html",
        "javascript",
        "json",
        "go",
        "gomod",
        "vue",
        "dart",
        "css",
        "ninja",
        "rst",
        "gowork",
        "gosum",
        "tsx",
        "lua",
        "markdown",
        "markdown_inline",
        "python",
        "dockerfile",
        "typescript",
        "vim",
        "vimdoc",
        "rust",
        "ron",
        "yaml",
        "php",
        "blade",
        "php_only",
      },
      highlight = { enable = true },
      indent = { enable = true },
    },
    config = function(_, opts)
      vim.defer_fn(function()
        require("nvim-treesitter.configs").setup(opts)
      end, 0)
    end,
  },
}
