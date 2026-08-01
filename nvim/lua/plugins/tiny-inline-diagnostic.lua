return {
  {
    "rachartier/tiny-inline-diagnostic.nvim",
    event = "VeryLazy",
    priority = 1000,
    config = function()
      require("tiny-inline-diagnostic").setup({
        preset = "modern",

        options = {
          show_source = {
            enabled = true,
            if_many = true,
          },

          multilines = {
            enabled = true,
            always_show = false,
          },

          throttle = 750,

          show_all_diags_on_cursorline = false,
        },
      })

      vim.diagnostic.config({
        virtual_text = false,
      })
    end,
  },
}
