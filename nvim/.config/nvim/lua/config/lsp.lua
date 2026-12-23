require("mason").setup()
require("mason-lspconfig").setup()

-- Every server gets nvim-cmp's completion capabilities.
vim.lsp.config('*', {
	capabilities = require('cmp_nvim_lsp').default_capabilities(),
})

-- Nvim maps [d and ]d by default; this opens the float after each jump.
vim.diagnostic.config({
	jump = {
		on_jump = function(diagnostic, bufnr)
			if diagnostic then
				vim.diagnostic.open_float({ bufnr = bufnr, scope = 'cursor', focus = false })
			end
		end,
	},
})

-- K (hover) is also a Nvim default once a server attaches.
vim.api.nvim_create_autocmd('LspAttach', {
	desc = 'LSP actions',
	callback = function(ev)
		-- nowait: Nvim maps grn, gra, grr, gri, and grt by default, so gr
		-- would otherwise wait for another key before running.
		local bufmap = function(mode, lhs, rhs)
			vim.keymap.set(mode, lhs, rhs, { buf = ev.buf, nowait = true })
		end
		bufmap('n', 'gd', vim.lsp.buf.definition)
		bufmap('n', 'gD', vim.lsp.buf.declaration)
		bufmap('n', 'gi', vim.lsp.buf.implementation)
		bufmap('n', 'go', vim.lsp.buf.type_definition)
		bufmap('n', 'gr', vim.lsp.buf.references)
		bufmap('n', 'gs', vim.lsp.buf.signature_help)
		bufmap('n', '<F2>', vim.lsp.buf.rename)
		bufmap('n', '<F3>', function() vim.lsp.buf.format({ async = true }) end)
		bufmap({ 'n', 'x' }, '<F4>', vim.lsp.buf.code_action)
		bufmap('n', 'gl', vim.diagnostic.open_float)
	end
})

-- nvim-lspconfig supplies each server's cmd, filetypes, and root detection,
-- so a server needs only vim.lsp.enable() plus your own settings. Servers
-- installed with :Mason are enabled automatically by mason-lspconfig.
-- vim.lsp.config('gopls', {
-- 	settings = {
-- 		gopls = {
-- 			analyses = {
-- 				unusedparams = true,
-- 			},
-- 			staticcheck = true,
-- 			gofumpt = true,
-- 		},
-- 	},
-- })
-- vim.lsp.enable('gopls')

-- vim.lsp.config('lua_ls', {
-- 	settings = {
-- 		Lua = {
-- 			diagnostics = {
-- 				globals = { 'vim' }
-- 			}
-- 		}
-- 	}
-- })
-- vim.lsp.enable('lua_ls')

vim.lsp.config('expert', {
	cmd = { '/Users/gnjulaka/Documents/work/LSP/expert_darwin_arm64', '--stdio' },
})
vim.lsp.enable('expert')
