return {
  -- LuaSnip - provides snippets functionality
  {
    "L3MON4D3/LuaSnip",
    dependencies = {
      "saadparwaiz1/cmp_luasnip",
      "rafamadriz/friendly-snippets",
    },
  },

  -- Autopairs - close brackets automatically
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {
      check_ts = true, -- Use Treesitter for better context-based pairing
      enable_moveright = true, -- Moves cursor inside pairs
      fast_wrap = {}, -- Enables wrapping existing text with pairs
    },
  },

  -- Highlight colors - highlights colors in code
  {
    "brenoprata10/nvim-highlight-colors",
    opts = {
      ---@usage 'background'|'foreground'|'virtual'
      render = "virtual",
      virtual_symbol = '󱓻',
    },
  },

  -- CMP - provides autocompletion functionality
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-path",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-nvim-lua",
    },
    config = function()
      local cmp = require("cmp")
      require("luasnip.loaders.from_vscode").lazy_load()

      cmp.setup({
        snippet = {
          expand = function(args)
            require("luasnip").lsp_expand(args.body)
          end,
        },

        -- window = {
        --   completion = cmp.config.window.bordered(),
        --   documentation = cmp.config.window.bordered(),
        -- },

        mapping = cmp.mapping.preset.insert({
          ["<C-b>"] = cmp.mapping.scroll_docs(-4),
          ["<C-f>"] = cmp.mapping.scroll_docs(4),
          ["<C-Space>"] = cmp.mapping.complete(),
          ["<C-e>"] = cmp.mapping.abort(),
          -- ["<CR>"] = cmp.mapping.confirm({ select = true }),
          ["<Tab>"] = cmp.mapping.confirm({ select = true }),
        }),

        formatting = {
          format = require("nvim-highlight-colors").format
        },

        sources = cmp.config.sources({
          { name = "path" },
          { name = "nvim_lsp" },
          { name = "luasnip" },
          { name = "buffer" },
          { name = "render-markdown" },
        }),
      })
    end,
  },

  -- Copilot - provides GitHub Copilot integration
  {
    "github/copilot.vim",
    enabled = false,
  },
}

