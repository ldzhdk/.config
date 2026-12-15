vim.pack.add({
    { src = "https://github.com/nvim-treesitter/nvim-treesitter", branch = "main" },
    --
    "https://github.com/nvim-mini/mini.nvim",
    "https://github.com/rafamadriz/friendly-snippets",
    "https://github.com/neovim/nvim-lspconfig",
    "https://github.com/tpope/vim-fugitive",
    "https://github.com/ibhagwan/fzf-lua",
    "https://github.com/olexsmir/gopher.nvim",
    "https://github.com/m4xshen/autoclose.nvim",
    "https://github.com/nvim-tree/nvim-tree.lua"
})

local fzf = require("fzf-lua")

vim.keymap.set("n", "<leader>ff", fzf.files,       { desc = "Find files" })
vim.keymap.set("n", "<leader>fg", fzf.live_grep,   { desc = "Live grep" })
vim.keymap.set("n", "<leader>fb", fzf.buffers,     { desc = "Buffers" })
vim.keymap.set("n", "<leader>fh", fzf.helptags,    { desc = "Help tags" })
vim.keymap.set("n", "<leader>fr", fzf.oldfiles,    { desc = "Recent files" })
vim.keymap.set("n", "<leader>fw", fzf.grep_cword,  { desc = "Grep word under cursor" })

require("autoclose").setup()

require("nvim-tree").setup({
    view = {
        side = "right",
        width = 35,
    },
    git = {
        enable = true,
        ignore = false,
        timeout = 400,
    },
    diagnostics = {
        enable = true,
        show_on_dirs = true,
        show_on_open_dirs = false,
    },
    renderer = {
        highlight_git = "name",      -- "none" | "icon" | "name" | "all"
        icons = {
            show = {
                git = false,
                diagnostics = false,
            },
        },
    },
})


require("gopher").setup({})

require("mini.notify").setup({
    content = {
        format = function(notif)
            return notif.msg
        end,
    },
})

require("mini.cmdline").setup({
    autocorrect = { enable = false }
})

require("mini.surround").setup()
-- Default Keymaps
-- | `sa` | Add surrounding or Direct with 'saiw' |
-- | `sd` | Delete surrounding |
-- | `sr` | Replace surrounding |
-- | `sf` | Find surrounding (right) |
-- | `sF` | Find surrounding (left) |
-- | `sh` | Highlight surrounding |
-- | `sn` | Update n_lines |
-- | `l` / `n` | as suffix for prev/next |

local MiniExtra = require("mini.extra")
MiniExtra.setup()

require("mini.completion").setup({
    lsp_completion = {
        auto_setup = true,
    }
})

local MiniSnippets = require("mini.snippets")
MiniSnippets.setup({
    snippets = {
        MiniSnippets.gen_loader.from_lang(), -- loads friendly-snippets
    },
})
MiniSnippets.start_lsp_server({ match = false })

local MiniDiff = require("mini.diff")
MiniDiff.setup({
	source = MiniDiff.gen_source.git({ index = false }),
})

vim.keymap.set("n", "<leader>gg", "<cmd>tabnew | Git | only<cr>", { desc = "Fugitive Full Page New Tab" })
vim.keymap.set("n", "<leader>gd", "<cmd>Gvdiffsplit<CR>", { desc = "Git diff split", })
