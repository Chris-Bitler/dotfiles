-- How many columns a tab counts as
vim.opt.tabstop = 2

-- How many columns are inserted for a tab/indent
vim.opt.shiftwidth = 2

-- Insert spaces instead of tab characters
vim.opt.expandtab = true

-- Use multiple spaces instead of tab when editing
vim.opt.softtabstop = 2

-- Enable smart auto-indenting for new lines
vim.opt.smartindent = true

require("config.options")
require("config.keymaps")
require("config.lazy")

vim.api.nvim_create_autocmd("InsertLeave", {
	pattern = "*",
	callback = function()
		-- Check if the buffer is a normal, modifiable file before saving
		if vim.bo.modified and vim.bo.buftype == "" then
			vim.cmd("silent! write")
		end
	end,
})

-- Make diagnostic popups appear relatively quickly.
vim.opt.updatetime = 500
vim.cmd([[colorscheme solarized-osaka]])

vim.opt.whichwrap:append("<,>")
