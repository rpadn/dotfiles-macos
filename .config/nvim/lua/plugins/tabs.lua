return {
	'LukasPietzschmann/telescope-tabs',
	config = function()
		require('telescope').load_extension 'telescope-tabs'
		require('telescope-tabs').setup {
			-- Your custom config :^)
		}
        vim.keymap.set("n", "<leader>fw", ":Telescope telescope-tabs list_tabs<CR>")
	end,
	dependencies = { 'nvim-telescope/telescope.nvim' },
}
