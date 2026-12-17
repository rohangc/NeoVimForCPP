return {
  'NeogitOrg/neogit',

  dependencies = {
    'nvim-lua/plenary.nvim',           -- required
    'dlyongemallo/diffview-plus.nvim', -- optional - Diff integration

    -- Only one of these is needed.
    'folke/snacks.nvim', -- optional (picker integration)
    --'ibhagwan/fzf-lua',              -- optional
    --'echasnovski/mini.pick',         -- optional
  },

  config = true,

  keys = {
    { '<leader>ng', function() require('neogit').open() end, desc = 'Neogit', mode = 'n' }
  }
}
