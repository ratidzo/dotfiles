
return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      -- Install required parsers for TypeScript, TSX/JSX, and HTML
      require("nvim-treesitter").install({
        "typescript",
        "tsx",
        "javascript",
        "html",
        "css",
        "json",
      })

      -- Enable built-in Neovim Treesitter highlighting for these filetypes
      vim.api.nvim_create_autocmd("FileType", {
        pattern = { "typescript", "typescriptreact", "javascript", "javascriptreact", "html", "css", "json" },
        callback = function()
          vim.treesitter.start()
        end,
      })
    end,
  },
  {
    "windwp/nvim-ts-autotag",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    opts = {
      opts = {
        enable_close = true,          -- Auto-close JSX/HTML tags
        enable_rename = true,         -- Auto-rename paired tags
        enable_close_on_slash = true, -- Auto-close on trailing </
      },
    },
  },
}

