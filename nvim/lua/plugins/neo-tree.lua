return {
	"nvim-neo-tree/neo-tree.nvim",
	branch = "v3.x",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-tree/nvim-web-devicons",
		"MunifTanjim/nui.nvim",
	},
	opts = {
		filesystem = {
			filtered_items = {
				visible = true,
				hide_dotfiles = false,
				hide_gitignored = false,
			},
		},
	},
	keys = {
		{
			"<C-t>",
			function()
				require("neo-tree.command").execute({
					toggle = true,
					dir = vim.uv.cwd(),
				})
			end,
			desc = "Toggle Neo-tree",
		},
	},
}
