vim.pack.add({
    -- language server protocol
    { src = "https://github.com/nvim-treesitter/nvim-treesitter", branch = "main" },
    "https://github.com/neovim/nvim-lspconfig",
    "https://github.com/olexsmir/gopher.nvim",
    -- code formatting
    "https://github.com/rafamadriz/friendly-snippets",
    "https://github.com/m4xshen/autoclose.nvim",
    -- navigation
    "https://github.com/ibhagwan/fzf-lua",
    "https://github.com/nvim-tree/nvim-tree.lua",
    "https://github.com/nvim-mini/mini.nvim",
    "https://github.com/tpope/vim-fugitive",
    -- smooth scroll / cursor
    "https://github.com/karb94/neoscroll.nvim",
    "https://github.com/sphamba/smear-cursor.nvim"
})

-- smooth scroll / cursor

-- require("neoscroll").setup({
--     mappings = {                 -- Keys to be mapped to their corresponding default scrolling animation
--         '<C-u>', '<C-d>',
--         '<C-b>', '<C-f>',
--         '<C-y>', '<C-e>',
--         'zt', 'zz', 'zb',
--     },
--     hide_cursor = true,          -- Hide cursor while scrolling
--     stop_eof = true,             -- Stop at <EOF> when scrolling downwards
--     respect_scrolloff = false,   -- Stop scrolling when the cursor reaches the scrolloff margin of the file
--     cursor_scrolls_alone = true, -- The cursor will keep on scrolling even if the window cannot scroll further
--     duration_multiplier = 0.5,   -- Global duration multiplier
--     easing = 'linear',           -- Default easing function
--     pre_hook = nil,              -- Function to run before the scrolling animation starts
--     post_hook = nil,             -- Function to run after the scrolling animation ends
--     performance_mode = false,    -- Disable "Performance Mode" on all buffers.
--     ignored_events = {           -- Events ignored while scrolling
--         'WinScrolled', 'CursorMoved'
--     },
-- })

require("smear_cursor").setup({
    stiffness = 0.8,
    trailing_stiffness = 0.5,
})

-- navigation

local fzf = require("fzf-lua")

vim.keymap.set("n", "<leader>ff", fzf.files,       { desc = "Find files" })
vim.keymap.set("n", "<leader>fg", fzf.live_grep,   { desc = "Live grep" })
vim.keymap.set("n", "<leader>fb", fzf.buffers,     { desc = "Buffers" })
vim.keymap.set("n", "<leader>fh", fzf.helptags,    { desc = "Help tags" })
vim.keymap.set("n", "<leader>fr", fzf.oldfiles,    { desc = "Recent files" })
vim.keymap.set("n", "<leader>fw", fzf.grep_cword,  { desc = "Grep word under cursor" })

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
                file = false,
                folder = false,
                folder_arrow = true,
                git = false,
                diagnostics = false,
                modified = false,
                hidden = false,
                bookmarks = true,
            },
        },
    },
})

-- code formatting

require("gopher").setup({})
require("autoclose").setup({})

require("mini.notify").setup({
  content = {
    format = function(notif)
      return notif.msg
    end,
  },
  window = {
    config = function()
      local has_statusline = vim.o.laststatus > 0
      local pad = vim.o.cmdheight + (has_statusline and 1 or 0)
      return {
        anchor = "SW",           -- bottom left
        col = 0,
        row = vim.o.lines - pad,
        border = "single",
      }
    end,
    max_width_share = 0.3,       -- window can take at most 30% of screen width (default 0.382)
    winblend = 25,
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
