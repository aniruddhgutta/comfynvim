return {
	-- Mason
	{
		"williamboman/mason.nvim",
		lazy = false,
		config = function()
			require("mason").setup()
		end,
		opts = {
			ensure_installed = {
				"bash-language-server",
				"bash-debug-adapter",
				"prettier",
				"shellcheck",
				"clangd",
				"lua-language-server",
				"jsonlint",
				"json-lsp",
				"lemminx",
				"xmlformatter",
				"yaml-language-server",
				"yamllint",
				"yamlfix",
			},
		},
	},

	-- Mason-lspconfig
	{
		"williamboman/mason-lspconfig.nvim",
		lazy = false,
		config = function()
			require("mason-lspconfig").setup({
				ensure_installed = {
					"bashls",
					"clangd",
					"lua_ls",
					"jsonls",
					"lemminx",
					"yamlls",
				},
				automatic_installation = true,
			})
		end,
	},

	-- Lspconfig
	{
		"neovim/nvim-lspconfig",
		lazy = false,
		config = function()
			local capabilities = require("cmp_nvim_lsp").default_capabilities()
			local lspconfig = require("lspconfig")

			-- Dynamic LSP server setup
			local servers = {
				bashls = {
					filetypes = { "sh", "zsh" },
				},
				clangd = {},
				lua_ls = {
					settings = {
						Lua = {
							diagnostics = {
								globals = { "vim" }, -- Avoid undefined 'vim' warning in Lua configs
							},
						},
					},
				},
				jsonls = {},
				lemminx = {},
				yamlls = {},
			}

			for server, config in pairs(servers) do
				config.capabilities = capabilities
				lspconfig[server].setup(config)
			end
		end,
	},
}
