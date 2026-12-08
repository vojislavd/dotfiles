return {
	'nvim-telescope/telescope.nvim',
	dependencies = { 'nvim-lua/plenary.nvim' },

	config = function()
		local telescope = require('telescope')
		local builtin = require('telescope.builtin')

		telescope.setup {
			defaults = {
				vimgrep_arguments = {
					"rg",
					"--color=never",
					"--no-heading",
					"--with-filename",
					"--line-number",
					"--column",
					"--smart-case",
					"--hidden",        -- include dotfiles
					"--glob=!.git/",   -- but not the .git folder
				},
			},
			pickers = {
				find_files = {
					find_command = { "rg", "--files", "--hidden", "--glob=!.git/" },
				},
			},
		}

		vim.keymap.set('n', '<leader>ff', builtin.find_files, { silent = true, desc = 'Telescope find files' })
		vim.keymap.set('n', '<leader>fg', builtin.live_grep, { silent = true, desc = 'Telescope live grep' })
		vim.keymap.set('n', '<leader>fb', builtin.buffers, { silent = true, desc = 'Telescope buffer' })
		vim.keymap.set('n', '<leader>fh', builtin.help_tags, { silent = true, desc = 'Telescope help tags' })
	end,
}
