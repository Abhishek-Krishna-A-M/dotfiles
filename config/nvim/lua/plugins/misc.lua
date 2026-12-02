-- Ultra-clean, high-performance misc plugins
return {

  -- Tmux navigation (zero overhead, lazy-loaded on command)
  {
    'christoomey/vim-tmux-navigator',
    cmd = {
      "TmuxNavigateLeft",
      "TmuxNavigateDown",
      "TmuxNavigateUp",
      "TmuxNavigateRight",
    },
    keys = {
      { "<C-h>", "<cmd>TmuxNavigateLeft<cr>", desc = "Navigate Left" },
      { "<C-j>", "<cmd>TmuxNavigateDown<cr>", desc = "Navigate Down" },
      { "<C-k>", "<cmd>TmuxNavigateUp<cr>", desc = "Navigate Up" },
      { "<C-l>", "<cmd>TmuxNavigateRight<cr>", desc = "Navigate Right" },
    },
  },

  -- Auto-detect indentation (very light, lazy-loaded on buffer open)
  {
    'tpope/vim-sleuth',
    event = { "BufReadPre", "BufNewFile" },
  },

  -- Git integration (medium cost, only loads on command)
  {
    'tpope/vim-fugitive',
    cmd = { "Git", "G", "GBrowse", "Gdiffsplit" },
  },

  -- OPTIONAL: GitHub integration for fugitive (loads only when opening GitHub)
  {
    'tpope/vim-rhubarb',
    event = "VeryLazy",
  },

  -- Lightweight TODO highlights (lazy-loaded)
  {
    'folke/todo-comments.nvim',
    event = "BufReadPost",
    dependencies = { 'nvim-lua/plenary.nvim' },
    opts = { signs = false },
  },

  -- Colorizer (lazy-loaded on buffer open)
  {
    "NvChad/nvim-colorizer.lua",
    event = "BufReadPost",
    opts = {},
  },
}
