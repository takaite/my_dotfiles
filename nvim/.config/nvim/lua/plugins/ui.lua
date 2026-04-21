return {
  -- Which-key: Guia de atalhos flutuante
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {}
  },

  -- Lualine: Barra de status profissional
  {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    config = function()
      require('lualine').setup({
        options = { theme = 'catppuccin' }
      })
    end
  },

  -- Bufferline: Abas visuais no topo
  {
    'akinsho/bufferline.nvim',
    version = "*",
    dependencies = 'nvim-tree/nvim-web-devicons',
    config = function()
      require("bufferline").setup({
        options = { mode = "buffers", separator_style = "slant" }
      })
      vim.keymap.set("n", "<Tab>", ":BufferLineCycleNext<CR>")
      vim.keymap.set("n", "<S-Tab>", ":BufferLineCyclePrev<CR>")
      vim.keymap.set("n", "<leader>x", ":bdelete<CR>")
    end,
  },
}
