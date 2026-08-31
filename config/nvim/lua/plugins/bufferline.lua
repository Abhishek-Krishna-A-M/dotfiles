return {
  {
    "nvim-tree/nvim-web-devicons",
    lazy = true,
    config = function()
      -- Native Native Lua Bufferline function
      function _G.MyTabLine()
        local s = ""
        local current_buf = vim.api.nvim_get_current_buf()
        local buffers = vim.api.nvim_list_bufs()
        local devicons_ok, devicons = pcall(require, "nvim-web-devicons")

        for _, buf in ipairs(buffers) do
          if vim.api.nvim_buf_is_valid(buf) and vim.bo[buf].buflisted then
            local name = vim.api.nvim_buf_get_name(buf)
            local filename = (name == "") and "[No Name]" or vim.fn.fnamemodify(name, ":t")

            local icon = ""
            if devicons_ok then
              local ic = devicons.get_icon(filename, nil, { default = true })
              if ic then icon = ic .. " " end
            end

            local modified = vim.bo[buf].modified and " ●" or ""

            if buf == current_buf then
              s = s .. "%#TabLineSel# " .. icon .. filename .. modified .. " %*"
            else
              s = s .. "%#TabLine# " .. icon .. filename .. modified .. " %*"
            end
          end
        end

        s = s .. "%#TabLineFill#%="
        return s
      end

      vim.opt.tabline = "%!v:lua.MyTabLine()"
      vim.opt.showtabline = 2

      -- Transparency overrides
      local transparent = { bg = "NONE", ctermbg = "NONE" }
      vim.api.nvim_set_hl(0, "TabLineFill", transparent)
      vim.api.nvim_set_hl(0, "TabLine", transparent)
    end,
  },
}
