return {
  -- 1. Simple Conflict Resolution (lazy-loaded on first buffer read)
  {
    "akinsho/git-conflict.nvim",
    version = "*",
    event = "BufReadPost",
    config = true,
  },

  -- 2. Inline Git gutter signs & hunk actions
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      signs = {
        add          = { text = "┃" },
        change       = { text = "┃" },
        delete       = { text = "_" },
        topdelete    = { text = "‾" },
        changedelete = { text = "~" },
        untracked    = { text = "┆" },
      },
      current_line_blame = false, -- Keep off so it doesn't poll git on every cursor move
      on_attach = function(bufnr)
        local gs = require("gitsigns")
        local map = function(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, silent = true, desc = desc })
        end

        -- Jump between Git changes (matches your ]b / [b and ]d / [d style)
        map("n", "]h", function()
          if vim.wo.diff then return "]c" end
          vim.schedule(function() gs.next_hunk() end)
          return "<Ignore>"
        end, "Next Git hunk")

        map("n", "[h", function()
          if vim.wo.diff then return "[c" end
          vim.schedule(function() gs.prev_hunk() end)
          return "<Ignore>"
        end, "Previous Git hunk")

        -- Hunk actions
        map("n", "<leader>hp", gs.preview_hunk, "Preview Git hunk")
        map("n", "<leader>hr", gs.reset_hunk, "Reset Git hunk")
        map("n", "<leader>hs", gs.stage_hunk, "Stage Git hunk")
        map("n", "<leader>hb", function() gs.blame_line({ full = true }) end, "Blame line")
      end,
    },
  },
}
