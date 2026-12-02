return {
  {
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    build = ':TSUpdate',

    config = function()
      -- Install the parsers for tree-sitter
      require('nvim-treesitter').install({
        'bash',
        'c',
        'css',
        'html',
        'go',
        'java',
        'javascript',
        'json',
        'lua',
        'markdown',
        'markdown_inline',
        'python',
        'query',
        'ruby',
        'rust',
        'typescript',
        'tsx',
        'vim',
        'vimdoc',
        'yaml',
      })

      -- Enable Tree-sitter highlighting
      vim.api.nvim_create_autocmd('FileType', {
        callback = function(args)
          -- skip special buffers (directories, terminals, help, etc.)
          if vim.bo[args.buf].buftype ~= '' or vim.bo[args.buf].filetype == 'directory' then
            return
          end

          vim.treesitter.start()
 
          -- Enable Tree-sitter folding
          vim.wo.foldmethod = 'expr'
          vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
          vim.wo.foldenable = true
          vim.wo.foldlevel = 99
        end,
      })
   end,
  }
}
