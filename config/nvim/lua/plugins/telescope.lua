return {
  "nvim-telescope/telescope.nvim",
  cmd = "Telescope",
  dependencies = {
    "nvim-lua/plenary.nvim",
    -- Compiled C sorter: fixes Telescope lag on large repos
    {
      "nvim-telescope/telescope-fzf-native.nvim",
      build = "make",
    },
  },

  keys = {
    { "<leader>ff", function() require("telescope.builtin").find_files() end, desc = "Find Files" },
    { "<leader>fg", function() require("telescope.builtin").live_grep() end, desc = "Live Grep" },
    { "<leader>fb", function() require("telescope.builtin").buffers() end, desc = "Buffers" },
    { "<leader>fh", function() require("telescope.builtin").help_tags() end, desc = "Help Tags" },

    -- Helix-style function / variable / component search
    {
      "<leader>fs",
      function() require("telescope.builtin").lsp_document_symbols() end,
      desc = "Document Symbols (Functions/Vars)",
    },
    {
      "<leader>fS",
      function() require("telescope.builtin").lsp_workspace_symbols() end,
      desc = "Workspace Symbols",
    },
  },

  opts = {
    defaults = {
      preview = true,
      sorting_strategy = "ascending",
      layout_config = { prompt_position = "top" },
    },
  },

  config = function(_, opts)
    local telescope = require("telescope")
    telescope.setup(opts)
    pcall(telescope.load_extension, "fzf")
  end,
}
