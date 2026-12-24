
-- keymaps for telescope
local builtin = require('telescope.builtin')
local lsp = vim.lsp.buf

vim.keymap.set('n', '<leader><leader>', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>g', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>b', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>h', builtin.help_tags, { desc = 'Telescope help tags' })

-- lsp
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("UserLspKeymaps", { clear = true }),
	callback = function(args)
		local opts = { buffer = args.buff }
		vim.keymap.set("n", "gd", lsp.definition, opts)
		vim.keymap.set("n", "gr", lsp.references, opts)
		vim.keymap.set("n", "H", lsp.hover, opts)
		vim.keymap.set("n", "<leader>rn", lsp.rename, opts)
		vim.keymap.set("n", "<leader>cd", lsp.code_action, opts)
	end,
})


-- launch explorer (I'm using the default netrw)
vim.keymap.set('n', '<leader>e', vim.cmd.Ex, { desc = 'launch netrw in current working directory' })
