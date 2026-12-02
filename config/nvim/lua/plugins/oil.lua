return {
  "stevearc/oil.nvim",
  event = "VeryLazy",
  keys = {
    { "-", "<cmd>Oil<CR>", desc = "Open parent directory (Oil)" },
    { "<leader>e", "<cmd>Oil<CR>", desc = "File explorer" },
  },
  opts = {
    default_file_explorer = true,
    delete_to_trash = false,
    skip_confirm_for_simple_edits = true,
    view_options = {
      show_hidden = false,
      natural_order = true,
    },
    float = {
      padding = 2,
      border = "rounded",
    },
    keymaps = {
      ["<CR>"] = "actions.select",
      ["-"] = "actions.parent",
      ["q"] = "actions.close",
      -- Manual CD if you ever need it
      ["<leader>cd"] = "actions.cd",
      -- PREVIEW
      ["p"] = function()
        require("oil").open_preview()
      end,
    },
  },
  config = function(_, opts)
    require("oil").setup(opts)

    -- Change window-local directory when entering an Oil buffer (safe: won't
    -- break LSP/Telescope project roots like a global chdir would).
    vim.api.nvim_create_autocmd("BufEnter", {
      pattern = "oil://*",
      callback = function()
        local dir = require("oil").get_current_dir()
        if dir then
          vim.cmd.lcd(dir)
        end
      end,
    })
  end,
}
