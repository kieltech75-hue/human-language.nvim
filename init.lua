local M = {}

function M.setup(user_opts)
  local lspconfig = require('lspconfig')
  local default_config = {
    cmd = { 'python', '-m', 'human_language.lsp_server' },
    filetypes = { 'human' },
    root_dir = lspconfig.util.root_pattern('.git', 'human.toml', '.vscode'),
    settings = {},
    on_attach = function(client, bufnr)
      local opts = { noremap = true, silent = true }
      vim.api.nvim_buf_set_keymap(bufnr, 'n', 'gd', '<cmd>lua vim.lsp.buf.definition()<CR>', opts)
      vim.api.nvim_buf_set_keymap(bufnr, 'n', 'K', '<cmd>lua vim.lsp.buf.hover()<CR>', opts)
    end,
  }

  local config = vim.tbl_deep_extend('force', default_config, user_opts or {})

  lspconfig.human = {
    default_config = config,
  }

  lspconfig.human.setup({})
end

return M
