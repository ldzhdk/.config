require("mini.icons").setup()
MiniIcons.mock_nvim_web_devicons()

require("mini.tabline").setup({
  show_icons = true,
  set_vim_settings = true,      -- sets showtabline=2 (always visible)
  tabpage_section = "right",    -- "left", "right" or "none"
})

vim.keymap.set("n", "gt", "<cmd>bnext<cr>", { desc = "Next buffer" })
vim.keymap.set("n", "gT", "<cmd>bprevious<cr>", { desc = "Previous buffer" })

for i = 1, 9 do
  vim.keymap.set("n", "<leader>" .. i, function()
    local bufs = vim.fn.getbufinfo({ buflisted = 1 })
    if bufs[i] then vim.api.nvim_set_current_buf(bufs[i].bufnr) end
  end, { desc = "Go to buffer " .. i })
end

require("mini.bufremove").setup()

vim.keymap.set("n", "<leader>bd", function()
  require("mini.bufremove").delete(0)       -- 0 = current buffer
end, { desc = "Delete buffer" })

vim.keymap.set("n", "<leader>bD", function()
  require("mini.bufremove").delete(0, true) -- force, discards unsaved changes
end, { desc = "Delete buffer (force)" })

vim.keymap.set("n", "<leader>bo", function()
  local cur = vim.api.nvim_get_current_buf()
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if buf ~= cur and vim.bo[buf].buflisted and not vim.bo[buf].modified then
      require("mini.bufremove").delete(buf)
    end
  end
end, { desc = "Delete other buffers" })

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

require("mini.cmdline").setup({
    autocorrect = { enable = false }
})
