
-- keymaps for telescope
local builtin = require('telescope.builtin')
local lsp = vim.lsp.buf
local diag = vim.diagnostic

vim.keymap.set('n', '<leader><leader>', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>g', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>b', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>h', builtin.help_tags, { desc = 'Telescope help tags' })

-- Core LSP actions
vim.keymap.set("n", "gd", lsp.definition, { desc = "LSP: Go to  Definition" })
vim.keymap.set("n", "gD", lsp.declaration, { desc = "LSP: Go to Declaration" })
vim.keymap.set("n", "gi", lsp.implementation, { desc = "LSP: Go to Implementation" })
vim.keymap.set("n", "gt", lsp.type_definition, { desc = "LSP: Type Definition" })
vim.keymap.set("n", "gr", lsp.references, { desc = "LSP: references" })
vim.keymap.set("n", "H", lsp.hover, { desc = "LSP: Hover Documentation" })
vim.keymap.set("n", "<leader>rn", lsp.rename, { desc = "LSP: Rename Symbol" })
vim.keymap.set("n", "<leader>ca", lsp.code_action, { desc = "LSP: Code Action" })
vim.keymap.set("n", "<leader>lf", lsp.format, { desc = "LSP: Format Buffer" })

-- Diagnostics (Typescript errors & warnings)
vim.keymap.set("n", "<leader>d", diag.open_float, { desc = "Diagnostics: Show Line Error" })
vim.keymap.set("n", "[d", function() diag.jump({ count = -1 }) end, { desc = "Diagnostics: Previous" })
vim.keymap.set("n", "]d", function() diag.jump({ count = 1 }) end, { desc = "Diagnostics: Next" })
vim.keymap.set("n", "<leader>q", diag.setloclist, { desc = "Diagnostics: Open List" })

-- Typescript / TSX specific (vtsls)
vim.keymap.set("n", "<leader>co", function()
	lsp.code_action({
		context = { only = { "source.organizeImports" }},
		apply = true,
	})
end, { desc = "TS: Organize Imports" })


-- launch explorer (I'm using the default netrw)
vim.keymap.set('n', '<leader>e', vim.cmd.Ex, { desc = 'launch netrw in current working directory' })

