-- Global
vim.g.mapleader = " "
local map = vim.keymap.set

-- General mappings
map("i", "jk", "<ESC>")
map("n", "<Esc>", "<cmd>noh<CR>", { desc = "general clear highlights" })
map("i", "<C-BS>", "<C-W>", {noremap = true, desc = "deletes word highlighted before cursror"})

-- Line numbers
map("n", "<leader>n", "<cmd>set nu!<CR>", { desc = "toggle line number" })
map("n", "<leader>rn", "<cmd>set rnu!<CR>", { desc = "toggle relative number" })
map("n", "<leader>ch", "<cmd>NvCheatsheet<CR>", { desc = "toggle nvcheatsheet" })

-- Lualine (buffers)
map("n", "<Tab>", ":bnext<CR>", { desc = "next buffer", noremap = true, silent = true })
map("n", "<S-Tab>", ":bprevious<CR>", { desc = "previous buffer", noremap = true, silent = true })
map("n", "<leader>x", ":bdelete<CR>", { desc = "close buffer", noremap = true, silent = true })

for i = 1, 9 do
  map("n", "<C-" .. i .. ">", function()
    vim.cmd("buffer " .. i)
  end, { desc = "go to buffer", noremap = true, silent = true })
end

-- NvimTree
map("n", "<leader>e", ":NvimTreeOpen <CR>", { desc = "open file tree" })

-- LSP
local lsp = vim.lsp.buf
map("n", "K", lsp.hover, { desc = "lsp hover" })
map("n", "<leader>gd", lsp.definition, { desc = "lsp defintion" })
map("n", "<leader>gr", lsp.references, { desc = "lsp references" })
map("n", "<leader>ga", lsp.code_action, { desc = "lsp code actions" })

-- Comment.nvim
map("n", "<leader>c", "gcc", { desc = "toggle comment", remap = true })
map("v", "<leader>c", "gc", { desc = "toggle comment", remap = true })

-- Lazy
map("n", "<leader>ls", ":Lazy sync<CR>", { desc = "sync lazy" })
map("n", "<leader>lu", ":Lazy update<CR>", { desc = "sync update" })
map("n", "<leader>lx", ":Lazy clean<CR>", { desc = "sync clean" })
