return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000, -- Garante que o tema seja carregado antes de outros plugins
    config = function()
      require("catppuccin").setup({
        flavour = "mocha", -- latte, frappe, macchiato, mocha
        background = {
          light = "latte",
          dark = "mocha",
        },
        transparent_background = false, -- mude para true se quiser o fundo do terminal
        show_end_of_buffer = false,
        integration_default = true,
        integrations = {
          cmp = true,
          gitsigns = true,
          nvimtree = true,
          treesitter = true,
          notify = true,
          mini = {
            enabled = true,
            indentscope_color = "",
          },
          -- Integração com plugins que já instalamos
          telescope = {
            enabled = true,
          },
          bufferline = true,
          which_key = true,
        },
      })

      -- Define o colorscheme após a configuração
      vim.cmd.colorscheme "catppuccin"
    end,
  },
}
