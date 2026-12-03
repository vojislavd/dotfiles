return {
	"neovim/nvim-lspconfig",
	dependencies = { 'hrsh7th/cmp-nvim-lsp' },
	config = function()
		-- Tell every server what nvim-cmp supports (needed for auto-import edits on completion)
		vim.lsp.config('*', {
			capabilities = require('cmp_nvim_lsp').default_capabilities(),
		})

		vim.lsp.config('intelephense', {
			commands = {
				IntelephenseIndex = {
					function()
						vim.lsp.buf.execute_command({ command = 'intelephense.index.workspace' })
					end,
				},
			},

		})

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
