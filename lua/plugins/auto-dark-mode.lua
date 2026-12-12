-- Follow macOS system appearance (light/dark) at runtime.
-- github-nvim-theme has separate colorscheme names per variant, so switching
-- `background` alone is not enough: reload the matching colorscheme.
local function set_variant(variant)
  local target = variant == "dark" and "github_dark" or "github_light"
  if vim.g.colors_name == target then return end
  vim.o.background = variant
  vim.cmd.colorscheme(target)
end

return {
  "f-person/auto-dark-mode.nvim",
  lazy = false,
  opts = {
    update_interval = 1000,
    set_dark_mode = function() set_variant "dark" end,
    set_light_mode = function() set_variant "light" end,
  },
}
