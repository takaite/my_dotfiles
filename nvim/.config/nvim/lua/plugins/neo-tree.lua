return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = {
    filesystem = {
      -- Isso impede que ele abra uma janela extra ao lidar com diretórios
      hijack_netrw_behavior = "disabled",
    },
    -- Sincroniza a árvore visual com o diretório atual
    sync_root_with_cwd = true,
  },
}
