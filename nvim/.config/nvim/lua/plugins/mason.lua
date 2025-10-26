-- plugin/mason.lua
return {
  {
    'williamboman/mason.nvim',
    config = function()
      require('mason').setup()
    end,
  },

  {
    'williamboman/mason-lspconfig.nvim',
    dependencies = {
      'williamboman/mason.nvim',
      'neovim/nvim-lspconfig', -- <--- required
    },
    config = function()
      require('mason-lspconfig').setup {
        ensure_installed = { 'jdtls', 'lua_ls', 'basedpyright', 'ruff' },
        automatic_installation = true,
      }
    end,
  },
}
