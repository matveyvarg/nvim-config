return {
	{
		"mhartington/formatter.nvim",
		config = function()
			require("formatter").setup({
				-- Enable or disable logging
				logging = true,
				-- Set the log level
				log_level = vim.log.levels.WARN,
				-- All formatter configurations are opt-in
				filetype = {
					-- Formatter configurations for filetype "lua" go here
					-- and will be executed in order
					lua = {
						require("formatter.filetypes.lua").stylua,
					},
                    python = {
                       require("formatter.filetypes.python").isort,
					   require("formatter.filetypes.python").black
                    },
					typescript = {
						require("formatter.filetypes.typescript").prettier,
						require("formatter.filetypes.typescript").tsfmt,
						require("formatter.filetypes.typescript").eslint_d,
					}
				},
			})
		end,
	},
}
