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
                file = true,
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

local function set_diag_colors()
  local hl = vim.api.nvim_set_hl
  hl(0, "NvimTreeDiagnosticErrorFileHL", { fg = "#e06c75", bold = true })
  hl(0, "NvimTreeDiagnosticWarnFileHL",  { fg = "#e5c07b" })
  hl(0, "NvimTreeDiagnosticInfoFileHL",  { fg = "#61afef" })
  hl(0, "NvimTreeDiagnosticHintFileHL",  { fg = "#56b6c2" })

  -- folders containing problem files
  hl(0, "NvimTreeDiagnosticErrorFolderHL", { fg = "#e06c75" })
  hl(0, "NvimTreeDiagnosticWarnFolderHL",  { fg = "#e5c07b" })
end

local function set_git_colors()
  local hl = vim.api.nvim_set_hl
  hl(0, "NvimTreeGitDirtyIcon",     { fg = "#e5c07b" }) -- unstaged
  hl(0, "NvimTreeGitStagedIcon",    { fg = "#98c379" }) -- staged
  hl(0, "NvimTreeGitNewIcon",       { fg = "#61afef" }) -- untracked
  hl(0, "NvimTreeGitDeletedIcon",   { fg = "#e06c75" }) -- deleted
  hl(0, "NvimTreeGitMergeIcon",     { fg = "#c678dd" }) -- merge conflict
  hl(0, "NvimTreeGitRenamedIcon",   { fg = "#56b6c2" }) -- renamed
  hl(0, "NvimTreeGitIgnoredIcon",   { fg = "#5c6370" }) -- ignored
end

local function apply_tree_colors()
  set_git_colors()
  set_diag_colors()
  set_git_colors()
end

vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("NvimTreeCustomColors", { clear = true }),
  callback = apply_tree_colors,
})

apply_tree_colors() -- covers an already-loaded colorscheme
