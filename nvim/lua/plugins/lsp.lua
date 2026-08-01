return {
	{
		"mason-org/mason.nvim",
		opts = {},
	},
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = { "mason-org/mason.nvim" },
		opts = {
			ensure_installed = {
				"eslint",
				"lua_ls",
				"jsonls",
			},
		},
	},
	{
		"neovim/nvim-lspconfig",
		config = function()
			vim.lsp.config("eslint", {})
			vim.lsp.config("jsonls", {})

			vim.lsp.config("lua_ls", {
				settings = {
					Lua = {
						diagnostics = {
							globals = { "vim" },
						},
					},
				},
			})

			vim.lsp.enable({
				"eslint",
				"jsonls",
				"lua_ls",
			})

			vim.diagnostic.config({
				virtual_text = true,
				signs = true,
				underline = true,
				update_in_insert = false,
				severity_sort = true,
				float = {
					border = "rounded",
					source = true,
				},
			})

			vim.api.nvim_create_autocmd("LspAttach", {
				callback = function(event)
					local map = function(keys, fn, desc)
						vim.keymap.set("n", keys, fn, {
							buffer = event.buf,
							desc = desc,
						})
					end

					map("K", vim.lsp.buf.hover, "Hover documentation")
					map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
					map("<leader>ca", vim.lsp.buf.code_action, "Code actions")

					map("<leader>d", vim.diagnostic.open_float, "Show diagnostic")
					map("[d", vim.diagnostic.goto_prev, "Previous diagnostic")
					map("]d", vim.diagnostic.goto_next, "Next diagnostic")
					map("<leader>q", vim.diagnostic.setloclist, "Diagnostics list")
				end,
			})

			vim.lsp.config("ts_ls", {
				init_options = {
					hostInfo = "neovim",
				},
			})

			vim.lsp.config("eslint", {
				settings = {
					workingDirectories = { mode = "auto" },
					format = false,
				},
			})

			vim.lsp.enable({
				"ts_ls",
				"eslint",
			})
		end,
	},
}
