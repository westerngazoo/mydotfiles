return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    main = "nvim-treesitter.configs",
    opts = {
      ensure_installed = {
        "lua", "vim", "vimdoc", "bash",
        "python", "rust", "typescript", "javascript", "tsx",
        "json", "yaml", "toml", "markdown", "markdown_inline",
      },
      highlight = { enable = true },
      indent = { enable = true },
      matchup = { enable = true },
    },
  },
}
