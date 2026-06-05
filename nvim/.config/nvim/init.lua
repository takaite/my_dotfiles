-- bootstrap lazy.nvim, LazyVim and your plugins
local arg = vim.fn.argv(0)
if arg ~= "" and vim.fn.isdirectory(arg) == 1 then
  vim.api.nvim_set_current_dir(arg)
end

require("config.lazy")
