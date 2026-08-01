return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	build = ":TSUpdate",
	opts = {
		ensure_install = {
			"typescript",
			"tsx",
			"javascript",
			"json",
			"lua",
			"html",
			"css",
			"bash",
			"yaml",
			"markdown",
		},
	},
	config = function(_, opts)
		require("nvim-treesitter").setup(opts)

		vim.api.nvim_create_autocmd("FileType", {
			pattern = {
				"typescript",
				"typescriptreact",
				"javascript",
				"javascriptreact",
				"json",
				"lua",
				"html",
				"css",
				"bash",
				"yaml",
				"markdown",
			},
			callback = function()
				pcall(vim.treesitter.start)
			end,
		})
	end,
}
