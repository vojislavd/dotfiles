return {
	"neovim/nvim-lspconfig",
	dependencies = { 'hrsh7th/cmp-nvim-lsp' },
	config = function()
		-- Tell every server what nvim-cmp supports (needed for auto-import edits on completion)
		vim.lsp.config('*', {
			capabilities = require('cmp_nvim_lsp').default_capabilities(),
		})

		-- :IntelephenseIndex re-indexes the PHP workspace
		vim.api.nvim_create_user_command('IntelephenseIndex', function()
			for _, client in ipairs(vim.lsp.get_clients({ name = 'intelephense' })) do
				client:exec_cmd({ title = 'Index workspace', command = 'intelephense.index.workspace' })
			end
		end, { desc = 'Re-index the PHP workspace' })

		vim.lsp.config('rust_analyzer', {
			settings = {
				['rust-analyzer'] = {
					completion = {
						autoimport = { enable = true },
					},
					imports = {
						granularity = { group = 'module' },
						prefix = 'crate',
					},
					cargo = { allFeatures = true },
				},
			},
		})

		vim.lsp.enable({ 'intelephense', 'rust_analyzer' })
	end
}
