-- ~/.config/nvim/lua/plugins/markdown-preview.lua
return {
  {
    "iamcco/markdown-preview.nvim",
    lazy = false,
    dependencies = { "nvim-lua/plenary.nvim" },
    build = function()
      vim.fn["mkdp#util#install"]()
    end,
    keys = {
      {
        "<leader>mp",
        function()
          vim.cmd("MarkdownPreview")
        end,
        desc = "Markdown preview",
        ft = "markdown",
      },
    },
    config = function()
      vim.g.mkdp_auto_close = 1
      vim.g.mkdp_preview_options = {
        mkit = {},
        katex = {},
        uml = {},
        disable_filename = true,
      }
    end,
    ft = "markdown",
  },
}
