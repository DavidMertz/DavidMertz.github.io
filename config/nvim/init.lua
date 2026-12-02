local vim = vim
-- Add packages using built-in manager
vim.pack.add({
	"https://github.com/neovim/nvim-lspconfig",
	"http://github.com/tpope/vim-sensible",
	"https://github.com/ibhagwan/fzf-lua",
	"https://github.com/catgoose/nvim-colorizer.lua",
	"https://github.com/nvim-treesitter/nvim-treesitter",
	"https://github.com/nvim-lua/plenary.nvim",
	"https://github.com/mikavilpas/yazi.nvim",
	"https://github.com/mplusp/pack-manager.nvim",
	"https://github.com/chenyu76/draftsman.nvim",
	"https://github.com/saghen/blink.lib",
	"https://github.com/saghen/blink.cmp",
	"https://github.com/m4xshen/smartcolumn.nvim",
})

-- Ty LSP settings, if we want them
vim.lsp.config("ty", { settings = { ty = {} } }) -- ty lsp settings
vim.lsp.enable("ty")

-- Fzf-lua setup
require("fzf-lua").setup({ file_icons = false, winopts = { backdrop = 30 } })

-- Nvim-colorizer setup
vim.o.termguicolors = true
require("colorizer").setup()

-- Blink setup
local cmp = require("blink.cmp")
cmp.build():pwait()
cmp.setup({
	-- See :h blink-cmp-config-keymap for defining your own keymap
	keymap = { preset = "default" },
	completion = {
		documentation = {
			auto_show = false,
			window = { border = "rounded", scrollbar = false },
		},
		menu = {
			enabled = true,
			auto_show = true,
			scrollbar = false,
			border = "double", -- Defaults to `vim.o.winborder` on nvim 0.11+
			draw = {
				columns = { { "label" }, { "kind_icon" }, { "label_description" } },
				treesitter = { "lsp" },
			},
		},
		ghost_text = { enabled = false },
	},
	sources = { default = { "lsp", "path", "snippets", "buffer" } },
	fuzzy = { implementation = "rust" },
})

-- Smart column
require("smartcolumn").setup({
	colorcolumn = "88",
	-- lua/javascript: always hide the color-column guide there
	disabled_filetypes = { "help", "text", "markdown", "vim", "lua", "javascript" },
	custom_colorcolumn = {},
	scope = "file",
	editorconfig = true,
})

--  Some elements of appearance and behavior
vim.opt.autoindent = true -- always set autoindenting on
vim.opt.autowrite = true -- auto saves changes when quitting and swiching buffer
vim.opt.cindent = true -- cindent
vim.opt.cursorline = true
vim.opt.expandtab = true -- tabs are converted to spaces
vim.opt.foldmethod = "indent"
vim.opt.foldenable = false -- start in unfolded view
vim.opt.hlsearch = true -- highlight searches
vim.opt.incsearch = true -- do incremental searching
vim.opt.modeline = true -- document can set vim mode
vim.opt.modelines = 3 -- number lines checked for modelines
vim.opt.mouse = "a" -- enable mouse movement
vim.opt.backup = false -- do not keep aebackup file
vim.opt.ignorecase = false -- don't ignore case
vim.opt.linebreak = false -- Visual break at window width not tw setting
vim.opt.number = false -- do not show line numbers
vim.opt.startofline = false -- don't jump to first character when paging
vim.opt.ruler = true -- show the cursor position all the time
vim.opt.scrolloff = 3 -- keep 3 lines when scrolling
vim.opt.shiftwidth = 4 -- numbers of spaces to (auto)indent
vim.opt.shortmess = "atI" -- Abbreviate messages
vim.opt.showbreak = "››› " -- Continuation line indicator
vim.opt.showcmd = true -- display incomplete commands
vim.opt.smartindent = true -- smart indent
vim.opt.sm = true -- show matching braces
vim.opt.synmaxcol = 0 -- highlight very long lines
vim.opt.tabstop = 4 -- numbers of spaces of tab character
vim.opt.visualbell = true -- turn on visual bell
vim.opt.whichwrap = "b,s,h,l,<,>,[,]" -- move freely between files

-- Configure the diagnostics display and add keybindings
vim.diagnostic.config({
	virtual_text = {
		-- source = "always",  -- Or "if_many"
		prefix = "×", -- Could be '●', '■', '▎', 'x'
	},
	severity_sort = true,
	float = {
		source = "always",
		border = "rounded", -- frame for the <C-w>d diagnostics popup
		title = " Diagnostics ",
		title_pos = "center",
	},
})

-- Set the Leader key to comma
vim.g.mapleader = ","

-- Keybindings live in keymap.lua
require("keymap")

-- 'silent!' to ignore errors if not yet installed.
vim.cmd("silent! colorscheme lucider")

-- Yank history ring: new yanks shift the numbered registers down
-- (0 -> 1 -> ... -> 9), see utils.lua
require("utils").setup_register_ring()

