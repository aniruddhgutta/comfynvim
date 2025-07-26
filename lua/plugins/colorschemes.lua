return {
  {
    "folke/tokyonight.nvim",
    name = "tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = {},
  },

  {
    "Shatur/neovim-ayu",
    name = "ayu.nvim",
  },

  {
    "catppuccin/nvim",
    name = "catppuccin.nvim",
    opts = {
      term_colors = true,
      transparent_background = false,
      color_overrides = {
        mocha = {
          base = "#000000",
          mantle = "#000000",
          crust = "#000000",
        },
      },
      integrations = {
        telescope = true,
        cmp = true,
        nvimtree = true,
      },
    },
  },

  {
    "uZer/pywal16.nvim",
    -- for local dev replace with:
    -- dir = "~/your/path/pywal16.nvim",
    enabled = false,
    config = function()
      vim.cmd.colorscheme("pywal16")
    end,
  },
}
