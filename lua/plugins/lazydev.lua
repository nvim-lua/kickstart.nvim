-- Lua LSP types for the Neovim API and plugins, loaded per `require` instead of
-- indexing the whole runtimepath. Replaces neodev.nvim.
return {
  'folke/lazydev.nvim',
  ft = 'lua',
  opts = {
    library = {
      { path = '${3rd}/luv/library', words = { 'vim%.uv' } },
    },
  },
}
