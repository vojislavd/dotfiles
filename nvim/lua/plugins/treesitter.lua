return {
	'nvim-treesitter/nvim-treesitter',
	config = function ()
		require'nvim-treesitter.configs'.setup {
			ensure_installed = { "bash", "blade", "php", "php_only", "rust" },
			auto_install = true, -- installs other languages when you open a file
			highlight = {
				enable = true,
				additional_vim_regex_highlighting = false,
			},
		}
	end,
}

