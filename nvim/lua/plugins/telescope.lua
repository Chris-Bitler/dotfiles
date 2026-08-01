
return {
  {
    "nvim-telescope/telescope.nvim",
    enabled = true,
    keys = function()
      local function lsp_dropdown(opts)
        return vim.tbl_deep_extend("force", {
          theme = "dropdown",
          initial_mode = "normal",
          layout_config = {
            width = 0.85,
            height = 0.75,
            preview_width = 0.55,
          },
        }, opts or {})
      end

      return {
        {
          "<A-p>",
          function()
            require("telescope.builtin").find_files()
          end,
          desc = "Quick open file",
        },
        {
          "<A-S-f>",
          function()
            require("telescope.builtin").live_grep()
          end,
          desc = "Search workspace",
        },
        {
          "gd",
          function()
            require("telescope.builtin").lsp_definitions(lsp_dropdown())
          end,
          desc = "Goto Definition",
        },
        {
          "gr",
          function()
            require("telescope.builtin").lsp_references(lsp_dropdown({
              include_declaration = false,
            }))
          end,
          desc = "References",
        },
      }
    end,
  },
}
