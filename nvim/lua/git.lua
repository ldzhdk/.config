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

set_git_colors()

-- reapply if the colorscheme changes
vim.api.nvim_create_autocmd("ColorScheme", { callback = set_git_colors })
