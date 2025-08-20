return {
  "stevearc/aerial.nvim",
  opts = {
    layout = {
      max_width = 40,
      min_width = 20,
      default_direction = "right",
    },
    attach_mode = "window",
    show_guides = true,
    guides = {
      mid_item = "│",
      last_item = "└",
      nested_top = "─",
      whitespace = " ",
    },
  },
  keys = {
    {
      "<leader>so",
      function()
        local aerial = require("aerial")
        if aerial.is_open() then
          aerial.close()
          vim.cmd("wincmd p") -- return to previous window
        else
          aerial.open()
          aerial.focus()
        end
      end,
      desc = "Toggle & focus Symbols Outline",
    },
  },
}
