return {
  {
    "numToStr/Comment.nvim",
    event = { "BufReadPost", "BufNewFile" },
    opts = {},
  },

  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {},
  },

  { "machakann/vim-sandwich", event = "VeryLazy" },

  { "andymass/vim-matchup", event = "BufReadPost" },

  {
    "ggandor/leap.nvim",
    event = "VeryLazy",
    dependencies = { "tpope/vim-repeat" },
    config = function()
      require("leap").create_default_mappings()
    end,
  },

  { "airblade/vim-rooter", event = "BufReadPre" },

  { "ciaranm/securemodelines", event = "BufReadPre" },
}
