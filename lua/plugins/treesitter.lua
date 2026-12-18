return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		local ts = require("nvim-treesitter")
		ts.setup({
			install_dir = vim.fn.stdpath("data") .. "/site",
		})
		ts.install({ "python", "lua", "c" })
		-- 3. Turn on modern native highlighting via Neovim core APIs
		vim.api.nvim_create_autocmd("FileType", {
			desc = "Enable native tree-sitter highlighting on supported files",
			callback = function(args)
				-- pcall prevents throwing nasty errors if a file doesn't have a parser
				pcall(vim.treesitter.start, args.buf)
			end,
		})
	end,
}
