return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    "hrsh7th/cmp-nvim-lsp",
  },
  config = function()
    require("mason").setup()
    require("mason-lspconfig").setup({
      ensure_installed = { "clangd", "pyright" }
    })

    -- No Neovim 0.12, o objetivo é usar a configuração nativa
    -- O lspconfig agora serve apenas como um repositório de definições
    
    local capabilities = require('cmp_nvim_lsp').default_capabilities()

    -- Configuração para o Neovim 0.12+
    -- Isso usa as definições do lspconfig mas sem o "framework" antigo
    if vim.lsp.config then
      -- Configura os defaults para todos os LSPs
      vim.lsp.config("*", {
        capabilities = capabilities,
      })

      -- Habilita os servidores especificamente
      vim.lsp.enable("clangd")
      vim.lsp.enable("pyright")
    else
      -- Fallback caso o binário mude novamente (modo compatibilidade)
      local lspconfig = require('lspconfig')
      lspconfig.clangd.setup({ capabilities = capabilities })
      lspconfig.pyright.setup({ capabilities = capabilities })
    end
  end,
}
