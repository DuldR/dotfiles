local parsers = { "bash", "eex", "elixir", "heex", "javascript", "json", "yaml" }

require("nvim-treesitter").install(parsers)

-- Parser names aren't always filetypes (bash runs on "sh", eex on "eelixir").
local filetypes = vim.iter(parsers):map(vim.treesitter.language.get_filetypes):flatten():totable()
table.insert(filetypes, "markdown")

vim.api.nvim_create_autocmd("FileType", {
	pattern = filetypes,
	callback = function(ev)
		pcall(vim.treesitter.start, ev.buf)
		vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
	end,
})
