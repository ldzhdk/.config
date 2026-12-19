vim.pack.add({
    { src = "https://github.com/nvim-treesitter/nvim-treesitter", branch = "main" },
    "https://github.com/neovim/nvim-lspconfig",
    "https://github.com/olexsmir/gopher.nvim",
    "https://github.com/rafamadriz/friendly-snippets",
    "https://github.com/m4xshen/autoclose.nvim",
    "https://github.com/ibhagwan/fzf-lua",
    "https://github.com/nvim-tree/nvim-tree.lua",
    "https://github.com/nvim-mini/mini.nvim",
    "https://github.com/tpope/vim-fugitive",
    "https://github.com/nvim-lualine/lualine.nvim",
    "https://github.com/karb94/neoscroll.nvim",
    "https://github.com/sphamba/smear-cursor.nvim"
})

require("smear_cursor").setup({
    stiffness = 0.8,
    trailing_stiffness = 0.5,
})

require("lualine").setup({
  options = {
    theme = "auto",
    globalstatus = true,
    section_separators = "",
    component_separators = "|",
  },
})
