-- My minimal neovim config
require("options")
require("keybinds")
require("lazy-setup")

-- Set colorscheme
vim.cmd.colorscheme("metal")
-- vim.cmd.colorscheme("pywal16")
-- vim.cmd.colorscheme("tokyonight-night")
-- vim.cmd.colorscheme("ayu-dark")
-- vim.cmd.colorscheme("catppuccin-mocha")

-- Transparency and colorcolumn
vim.cmd("highlight Normal guibg=none")
vim.cmd("highlight NonText guibg=none")
