vim.o.winborder = "rounded"


vim.diagnostic.config({
  float = {
    -- Custom border with extra top & bottom padding lines
    border = {
      { "╭", "FloatBorder" },
      { "─", "FloatBorder" },
      { "╮", "FloatBorder" },
      { "│", "FloatBorder" },
      { "╯", "FloatBorder" },
      { "─", "FloatBorder" },
      { "╰", "FloatBorder" },
      { "│", "FloatBorder" },
    },
    source = true,   -- Show source (e.g., "vtsls", "eslint")
    header = "",     -- Remove the default "Diagnostics:" title line for a cleaner look
    prefix = "  ",   -- Left padding before each diagnostic message
    suffix = "  ",   -- Right padding after each diagnostic message
  },
})

