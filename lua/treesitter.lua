return function()
	require("nvim-treesitter").setup({
		install_dir = vim.fn.stdpath("data") .. "/site",
	})
	vim.treesitter.language.register("markdown", "mdx")

	vim.api.nvim_create_autocmd("FileType", {
		group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true }),
		callback = function(event)
			if vim.bo[event.buf].buftype ~= "" then
				return
			end
			local stats = vim.uv.fs_stat(vim.api.nvim_buf_get_name(event.buf))
			if stats and stats.size > 100 * 1024 then
				return
			end
			local lang = vim.treesitter.language.get_lang(vim.bo[event.buf].filetype)
			-- Missing parsers use Vim syntax until installed with :TSInstall.
			if not lang or not vim.treesitter.language.add(lang) then
				return
			end
			vim.treesitter.start(event.buf, lang)
			if vim.treesitter.query.get(lang, "indents") then
				vim.bo[event.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end
		end,
	})
end
