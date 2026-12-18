return {
	"neovim/nvim-lspconfig",
	dependencies = {
		"williamboman/mason.nvim",
		"williamboman/mason-lspconfig.nvim",
		"saghen/blink.cmp",
	},
	config = function()
		require("mason").setup()
		require("mason-lspconfig").setup({
			ensure_installed = { "clangd", "lua_ls", "pyright" },
		})

		-- Fetch completion capabilities from blink.cmp
		local capabilities = require("blink.cmp").get_lsp_capabilities()

		-- C/C++ Config
		vim.lsp.config("clangd", { capabilities = capabilities })
		vim.lsp.enable("clangd")

		-- Lua Config
		vim.lsp.config("lua_ls", { capabilities = capabilities })
		vim.lsp.enable("lua_ls")

		-- Python Config (Merged into the new native structure)
		vim.lsp.config("pyright", {
			capabilities = capabilities,
			settings = {
				python = {
					analysis = {
						-- Options are "off", "basic", "standard", "strict"
						typeCheckingMode = "off",
						-- Stops pyright from treating unread variables as warnings/hints
						diagnosticMode = "openFilesOnly",
					},
				},
			},
		})
		vim.lsp.enable("pyright")
	end,
}
