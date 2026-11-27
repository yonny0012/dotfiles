-- ~/.config/nvim/lua/plugins/mini.lua
return {
  {
    "echasnovski/mini.files",
    keys = {
      { "<leader>e", function() require("mini.files").open() end, desc = "Open mini.files" },
    },
    config = function()
      require("mini.files").setup({
        mappings = {
          go_in = "l",
          go_in_select = "L",
          go_out = "h",
          go_out_select = "H",
          create = "a",
          rename = "r",
          delete = "d",
        },
        windows = {
          width = 30,
          preview = true,
        },
      })
    end,
  },
}
