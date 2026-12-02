return {
  "neovim/nvim-lspconfig",
  event = { "BufReadPre", "BufNewFile" },
  cmd = { "LspInfo", "LspStart", "LspStop", "LspRestart" },

  config = function()
    vim.lsp.log.set_level(vim.log.levels.OFF)

    vim.diagnostic.config({
      virtual_text = false,
      signs = true,
      underline = true,
      severity_sort = true,
      update_in_insert = false,
      float = {
        border = "rounded",
        source = "if_many",
      },
    })

    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("UserLspKeymaps", { clear = true }),
      callback = function(ev)
        local map = function(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, {
            buffer = ev.buf,
            silent = true,
            desc = desc,
          })
        end

        map("n", "gd", vim.lsp.buf.definition, "Go to definition")
        map("n", "gr", vim.lsp.buf.references, "Find references")
        map("n", "gi", vim.lsp.buf.implementation, "Go to implementation")
        map("n", "K", vim.lsp.buf.hover, "Hover documentation")
        map("n", "<leader>rn", vim.lsp.buf.rename, "Rename symbol")
        map("n", "<leader>ca", vim.lsp.buf.code_action, "Code action")
        map("n", "<leader>d", vim.diagnostic.open_float, "Line diagnostics")
        map("n", "[d", function()
          vim.diagnostic.jump({ count = -1, float = true })
        end, "Previous diagnostic")
        map("n", "]d", function()
          vim.diagnostic.jump({ count = 1, float = true })
        end, "Next diagnostic")
        map("i", "<C-k>", vim.lsp.buf.signature_help, "Signature help")
      end,
    })

    local capabilities = vim.lsp.protocol.make_client_capabilities()
    capabilities.workspace = capabilities.workspace or {}
    capabilities.workspace.didChangeWatchedFiles = {
      dynamicRegistration = false,
    }

    local lsp = vim.lsp.config

    lsp("*", {
      capabilities = capabilities,
    })

    lsp("lua_ls", {
      settings = {
        Lua = {
          diagnostics = { globals = { "vim" } },
          workspace = {
            checkThirdParty = false,
            maxPreload = 100,
            preloadFileSize = 150,
          },
          telemetry = { enable = false },
        },
      },
    })

    lsp("vtsls", {
      settings = {
        typescript = {
          tsserver = { maxTsServerMemory = 2048 },
          preferences = { includePackageJsonAutoImports = "auto" },
        },
        vtsls = {
          autoUseWorkspaceTsdk = true,
          experimental = {
            completion = {
              enableServerSideFuzzyMatch = true,
              entriesLimit = 150,
            },
          },
        },
      },
    })

    lsp("tailwindcss", {
      settings = {
        tailwindCSS = {
          files = {
            exclude = {
              "**/.git/**",
              "**/node_modules/**",
              "**/.next/**",
              "**/dist/**",
              "**/build/**",
            },
          },
        },
      },
    })

    lsp("pyright", {
      settings = {
        python = {
          analysis = {
            typeCheckingMode = "basic",
            autoImportCompletions = true,
            useLibraryCodeForTypes = false,
          },
        },
      },
    })

    vim.lsp.enable({
      "lua_ls",
      "vtsls",
      "pyright",
      "html",
      "cssls",
      "jsonls",
      "tailwindcss",
      "clangd",
      "jdtls",
      "gopls",
    })
  end,
}
