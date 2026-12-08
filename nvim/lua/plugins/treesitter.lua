return {
	'nvim-treesitter/nvim-treesitter',
	branch = 'main',
	lazy = false,
	build = ':TSUpdate',
	config = function()
		local ts = require('nvim-treesitter')

		ts.install({ 'bash', 'blade', 'php', 'php_only', 'rust' })

		-- Turn on syntax colors for every file; install the language first if it's missing
		local available = ts.get_available()
		vim.api.nvim_create_autocmd('FileType', {
			callback = function(args)
				local lang = vim.treesitter.language.get_lang(args.match)
				if not lang then return end
				if vim.list_contains(available, lang) then
					ts.install(lang):await(function()
						pcall(vim.treesitter.start, args.buf, lang)
					end)
				else
					pcall(vim.treesitter.start, args.buf, lang)
				end
			end,
		})
	end,
}
