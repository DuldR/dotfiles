local lazy = require("lazy")

local plugins = {
	"tpope/vim-surround",
	"tpope/vim-fugitive",
	"preservim/vimux",
	"vim-test/vim-test",
	{
		"ellisonleao/gruvbox.nvim",
		lazy = Config.theme ~= "gruvbox",
		priority = 1000,
		config = function()
			require("config.theme.gruvbox")
		end
	},
	{
		"folke/tokyonight.nvim",
		lazy = Config.theme ~= "tokyonight",
		priority = 1000,
		config = function()
			require("config.theme.tokyonight")
		end
	},
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false,
		build = ":TSUpdate",
		config = function()
			require("config.nvim-treesitter")
		end
	},
	-- For manjaro
	{ 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
	-- { 'nvim-telescope/telescope-fzf-native.nvim', build = 'cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release && cmake --install build --prefix build' },
	{
		'nvim-telescope/telescope.nvim',
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-telescope/telescope-live-grep-args.nvim"

		},
		config = function()
			require("config.telescope")
		end
	},
	{
		"hrsh7th/nvim-cmp",
		dependencies = {
			"hrsh7th/cmp-nvim-lsp",
			"hrsh7th/cmp-buffer",
			"hrsh7th/cmp-path",
			{ "L3MON4D3/LuaSnip", dependencies = { "rafamadriz/friendly-snippets" } },
			"saadparwaiz1/cmp_luasnip"
		},
		config = function()
			require("config.nvim-cmp")
		end
	},
	{
		"neovim/nvim-lspconfig",
		dependencies = {
			"mason-org/mason-lspconfig.nvim"
		},
		config = function()
			require("config.lsp")
		end
	},
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = {
			"mason-org/mason.nvim"
		}
	},
	{
		"mason-org/mason.nvim",
		build = function()
			pcall(function()
				require("mason-registry").refresh()
			end)
		end
	},
	{
		"obsidian-nvim/obsidian.nvim",
		version = "*",
		ft = "markdown",
		cmd = "Obsidian",
		config = function()
			require("config.obsidian")
		end
	},
	{
		'nvim-tree/nvim-web-devicons',
		config = function()
			require("config.devicons")
		end
	}
}

lazy.setup(plugins, { rocks = { enabled = false } })
