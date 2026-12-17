vim.pack.add({
   { src = 'https://github.com/nvim-mini/mini.nvim' },
   { src = 'https://github.com/nvim-tree/nvim-tree.lua' },
   { src = 'https://github.com/mrjones2014/smart-splits.nvim' },
   { src = 'https://github.com/folke/drop.nvim' },
   { src = 'https://github.com/nvim-lua/plenary.nvim' },
   { src = 'https://github.com/nvim-telescope/telescope.nvim' },
   { src = 'https://github.com/nvim-telescope/telescope-ui-select.nvim' },
   { src = 'https://github.com/nvim-treesitter/nvim-treesitter',        version = 'main' },
   { src = 'https://github.com/neovim/nvim-lspconfig' },
   { src = 'https://github.com/mason-org/mason.nvim' },
   { src = 'https://github.com/mason-org/mason-lspconfig.nvim' },
   { src = 'https://github.com/sphamba/smear-cursor.nvim' },
   { src = 'https://github.com/folke/tokyonight.nvim' },
   { src = 'https://github.com/ramojus/mellifluous.nvim' },
   { src = 'https://github.com/lewis6991/satellite.nvim' },
   { src = 'https://github.com/sindrets/diffview.nvim' },
   { src = 'https://github.com/lewis6991/gitsigns.nvim' },
   { src = 'https://github.com/brianhuster/live-preview.nvim' },
   { src = 'https://github.com/leobeosab/tearout.nvim' },
   { src = 'https://github.com/morhetz/gruvbox' },
})

vim.opt.background = 'dark'
vim.cmd.colorscheme('gruvbox')
