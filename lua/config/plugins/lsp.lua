return {
  {
    "neovim/nvim-lspconfig",
    dependencies = { {
      "folke/lazydev.nvim",
      ft = "lua", -- only load on lua files
      opts = {
        library = {
          -- See the configuration section for more details
          -- Load luvit types when the `vim.uv` word is found
          { path = "${3rd}/luv/library", words = { "vim%.uv" } },
        },
      },
    },
    },
    config = function()
      vim.lsp.enable({
        'lua_ls',
        'gopls',
        'ruff',
        'basedpyright',
        'ruby_lsp',
        'ts_ls'
      })

      local lsp_group = vim.api.nvim_create_augroup('my.lsp', { clear = true })

      vim.api.nvim_create_autocmd('LspAttach', {
        group = lsp_group,
        callback = function(ev)
          local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))
          if not client then return end

          -- Only use Ruff for Python formatting
          if vim.bo[ev.buf].filetype == 'python' and client.name ~= 'ruff' then
            return
          end

          -- Auto-format ("lint") on save.
          -- Usually not needed if server supports "textDocument/willSaveWaitUntil".
          if client:supports_method('textDocument/formatting') then
            vim.api.nvim_create_autocmd('BufWritePre', {
              group = lsp_group,
              buffer = ev.buf,
              callback = function()
                vim.lsp.buf.format({
                  bufnr = ev.buf,
                  id = client.id,
                  timeout_ms = 2000
                })
              end,
            })
          end
        end,
      })
    end,
  }
}
