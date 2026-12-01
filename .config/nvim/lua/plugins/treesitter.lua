return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    build = ":TSUpdate",
    config = function()
        local treesitter = require("nvim-treesitter")
        treesitter.setup()
        require("nvim-treesitter").install({
            "lua",
            "vimdoc",
            "python",
            "go",
            "javascript",
            "c",
            "jsdoc",
            "bash",
            "markdown",
            "markdown_inline",
            "yaml"
        })

        vim.treesitter.language.register("templ", "templ")

        -- Start treesitter with error handling for unsupported filetypes
		vim.api.nvim_create_autocmd("FileType", {
			callback = function(args)
				pcall(function()
					vim.treesitter.start(args.buf)
				end)
                vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end,
		})
    end
}
