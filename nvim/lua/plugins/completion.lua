
-- lua/plugins/completion.lua
return {
  {
    "saghen/blink.cmp",
    version = "1.*",
    dependencies = { "rafamadriz/friendly-snippets" },
    opts = {
      keymap = { preset = "enter" }, -- <C-y> to accept, <C-n>/<C-p> to navigate, <C-space> to trigger
      appearance = {
        nerd_font_variant = "mono",
      },
      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
      },
      completion = { 
	      menu = {
		      border = "rounded",
		      padding = {1, 2 }, 
	      },
	      documentation = {
		      auto_show = true,
		      window = {
			      border = "rounded",
			      padding = { 1, 2 },
		      },
	      },
    },
  },
  }
}
