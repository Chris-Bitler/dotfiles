local timer = vim.uv.new_timer()
local delay_ms = 750

vim.diagnostic.config({
  virtual_text = false,
  update_in_insert = true,
  signs = true,
  underline = true,
  severity_sort = true,
})

local function show_diagnostic_float()
  vim.diagnostic.show(nil, 0)

  local line_diagnostics = vim.diagnostic.get(0, {
    lnum = vim.api.nvim_win_get_cursor(0)[1] - 1,
  })

  if #line_diagnostics > 0 then
    vim.diagnostic.open_float(nil, {
      scope = "line",
      focusable = false,
      border = "rounded",
      source = true,
    })
  end
end

local function hide_then_show()
  timer:stop()
  vim.diagnostic.hide(nil, 0)

  timer:start(delay_ms, 0, vim.schedule_wrap(show_diagnostic_float))
end

vim.api.nvim_create_autocmd({
  "InsertEnter",
  "TextChangedI",
  "TextChangedP",
  "CursorMovedI",
}, {
  callback = hide_then_show,
})

vim.api.nvim_create_autocmd("InsertLeave", {
  callback = function()
    timer:stop()
    show_diagnostic_float()
  end,
})
