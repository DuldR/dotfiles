-- Neovim falls back to ./?.lua and ./?.so for modules missing from
-- the runtimepath, so nvim in a cloned repo could run its code.
-- https://github.com/neovim/neovim/issues/38966
local function drop_cwd(paths)
	return vim.iter(vim.split(paths, ";"))
		:filter(function(p) return not vim.startswith(p, "./") end)
		:join(";")
end
package.path = drop_cwd(package.path)
package.cpath = drop_cwd(package.cpath)

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", -- latest stable release
		lazypath,
	})
end

vim.opt.rtp:prepend(lazypath)

vim.g.mapleader = " "
vim.g.loaded_netrwPlugin = 1

Config = {
	theme = "gruvbox"
	-- theme = "tokyonight"
}

require("config.lazy")

vim.wo.number = true
vim.wo.relativenumber = true
vim.o.tgc = true
vim.o.textwidth = 80
vim.o.formatoptions = 'qnj'
vim.o.shiftwidth = 2
vim.o.tabstop = 2
vim.o.cursorline = true
vim.o.splitbelow = true
vim.o.splitright = true
vim.o.conceallevel = 1
vim.opt.swapfile = false
vim.opt.spell = true
vim.opt.spelllang = "en_us"
vim.keymap.set({ "i", "c", "v", "s", "o", "n" }, "<C-\\>", "<Esc>", { desc = "Exit to normal mode" })
vim.keymap.set("n", "<Space>", "<Nop>", { silent = true, remap = false })
vim.keymap.set("n", "<leader>a", "<cmd>TestSuite<CR>")
vim.keymap.set("n", "<leader>t", "<cmd>:tabnew<CR>")
vim.keymap.set("n", "<leader>f", "<cmd>TestSuite --failed<CR>")
vim.keymap.set("n", "<leader>T", "<cmd>TestFile<CR>")
vim.keymap.set("n", "<leader>N", "<cmd>TestNearest<CR>")
vim.keymap.set("n", "<leader>q", "<cmd>VimuxCloseRunner<CR>")
vim.keymap.set("n", "<leader>;", "<cmd>VimuxOpenRunner<CR>")
vim.keymap.set("n", "<leader>ga", ":Git add -p<CR>")
vim.keymap.set("n", "<leader>gc", ":Git commit<CR>")
vim.keymap.set("n", "<leader>gg", ":0Gclog<CR>")
vim.keymap.set("n", "<leader>E", ":e#<CR>")
vim.keymap.set("n", "<leader>src", ":%s///gc<Left><Left><Left><Left>")
vim.keymap.set("v", "<leader>srv", ":s///gc<Left><Left><Left><Left>")
vim.keymap.set("n", "<leader>r", ":set relativenumber!<CR>")
vim.keymap.set("n", "<leader>ob", ":Obsidian new")
vim.keymap.set("n", "-", "<Plug>(nvim-dir-up)", { desc = "Open parent directory" })
vim.keymap.set("n", "q", "<Nop>")
vim.keymap.set("n", "Q", "<Nop>")
vim.g['test#strategy'] = 'vimux'
vim.g.VimuxOrientation = 'h'
vim.g.VimuxCloseOnExit = 1
vim.g.VimuxHeight = "30"

vim.cmd [[autocmd BufWritePre * lua vim.lsp.buf.format()]]
vim.cmd [[autocmd VimResized * wincmd =]]
