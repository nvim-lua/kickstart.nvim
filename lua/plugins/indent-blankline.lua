return {
  'lukas-reineke/indent-blankline.nvim',
  enabled = true,
  event = { 'BufReadPost', 'BufNewFile' },
  -- dependencies = {
  --   { 'HiPhish/rainbow-delimiters.nvim', lazy = true },
  -- },

  config = function(_)
    local highlight = {
      -- 'RainbowRed',
      -- 'RainbowYellow',
      'RainbowBlue',
      'RainbowOrange',
      'RainbowGreen',
      -- 'RainbowViolet',
      -- 'RainbowCyan',
      -- 'CursorColumn',
      -- 'WhiteSpace',
    }
    local hooks = require 'ibl.hooks'
    hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
      vim.api.nvim_set_hl(0, 'RainbowRed', { fg = '#E06C75' })
      vim.api.nvim_set_hl(0, 'RainbowYellow', { fg = '#E5C07B' })
      vim.api.nvim_set_hl(0, 'RainbowBlue', { fg = '#61AFEF' })
      vim.api.nvim_set_hl(0, 'RainbowOrange', { fg = '#D19A66' })
      vim.api.nvim_set_hl(0, 'RainbowGreen', { fg = '#98C379' })
      vim.api.nvim_set_hl(0, 'RainbowViolet', { fg = '#C678DD' })
      vim.api.nvim_set_hl(0, 'RainbowCyan', { fg = '#56B6C2' })
    end)

    -- bigfile.nvim's indent_blankline feature targets the v2 API; skip big files here instead.
    hooks.register(hooks.type.ACTIVE, function(bufnr)
      return vim.b[bufnr].bigfile_detected ~= 1
    end)

    -- vim.g.rainbow_delimiters = { highlight = highlight }

    require('ibl').setup {
      indent = {
        -- highlight = highlight,
        char = '┊',
        tab_char = '|',
      },
      scope = {
        enabled = true,
        show_start = false,
        show_end = false,
        highlight = highlight,
      },
      whitespace = {
        remove_blankline_trail = false,
      },
      exclude = {
        filetypes = {
          'NvimTree',
          'Trouble',
          'dashboard',
          'git',
          'help',
          'markdown',
          'notify',
          'packer',
          'sagahover',
          'terminal',
          'undotree',
        },
        buftypes = { 'terminal', 'nofile', 'prompt', 'quickfix' },
      },
    }
  end,
}
