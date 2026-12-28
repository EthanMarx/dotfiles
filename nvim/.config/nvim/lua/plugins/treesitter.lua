return {
  {
    -- Highlight, edit, and navigate code
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false,
    build = ':TSUpdate',
    config = function()
      local ts = require 'nvim-treesitter'

      ts.install {
        'bash', 'c', 'diff', 'html', 'lua', 'luadoc',
        'markdown', 'markdown_inline', 'query', 'vim', 'vimdoc',
      }

      -- The main branch no longer enables highlighting or installs missing
      -- parsers by itself, so do both when a file is opened.
      vim.api.nvim_create_autocmd('FileType', {
        group = vim.api.nvim_create_augroup('treesitter-start', { clear = true }),
        callback = function(args)
          local buf = args.buf
          if pcall(vim.treesitter.start, buf) then
            return
          end

          local lang = vim.treesitter.language.get_lang(args.match)
          if not lang or not vim.tbl_contains(ts.get_available(), lang) then
            return
          end
          ts.install(lang):await(vim.schedule_wrap(function()
            if vim.api.nvim_buf_is_valid(buf) then
              pcall(vim.treesitter.start, buf)
            end
          end))
        end,
      })
    end,
  },
}
-- vim: ts=2 sts=2 sw=2 et
