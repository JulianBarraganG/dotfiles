-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({
	  "git",
	  "clone",
	  "--filter=blob:none",
	  "--branch=stable",
	  lazyrepo,
	  lazypath
  })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end

vim.opt.rtp:prepend(lazypath)

require('lazy').setup({

  -- GitBlame (gitsigns) -- keymaps live in griffithai/remap.lua
  {
    "lewis6991/gitsigns.nvim",
    opts = {},
  };

  -- Telescope
  {
    'nvim-telescope/telescope.nvim',
    branch = 'master',
    dependencies = { {'nvim-lua/plenary.nvim'} }
  };


  -- VimTeX
  {
    'lervag/vimtex',
    lazy = false,
    init = function()
      vim.g.vimtex_view_general_viewer = 'evince'
    end
  };

  -- Colorschemes
  { 'NLKNguyen/papercolor-theme'};
  { 'catppuccin/nvim'};
  { 'folke/tokyonight.nvim'};

  -- Other Plugins
  {
	'nvim-treesitter/nvim-treesitter',
  	build = ':TSUpdate',
	branch = 'main',
  };
  'nvim-lua/plenary.nvim';
  'ThePrimeagen/harpoon';
  'mbbill/undotree';
  'tpope/vim-fugitive'; -- git

  -- File explorer (replace netrw)
  {
	'stevearc/oil.nvim',
  	dependencies = {'echasnovski/mini.icons', 'nvim-tree/nvim-web-devicons' }
  };

  -- LSP
  'neovim/nvim-lspconfig';
  'williamboman/mason.nvim';
  'williamboman/mason-lspconfig.nvim';

  -- Completion. Pinned to 1.* so lazy.nvim installs a release tag, which is
  -- what makes blink download its prebuilt fuzzy-matcher binary.
  {
    'saghen/blink.cmp',
    version = '1.*',
    opts = {
      -- <CR> accepts, as nvim-cmp did
      keymap = { preset = 'enter' },
      completion = { documentation = { auto_show = true } },
      sources = {
        default = { 'lsp', 'path', 'snippets', 'buffer' },
      },
      fuzzy = { implementation = 'prefer_rust_with_warning' },
    },
    opts_extend = { 'sources.default' },
  };

  -- R: console, object browser, and a built-in language server that completes
  -- objects from the running R session (including data-frame columns).
  -- R.nvim only splits vertically if the window is wider than
  -- min_editor_width + rconsole_width + 1 + numberwidth; the 80/80 defaults
  -- exceed this 158-column tmux window, so it falls back to a horizontal split.
  {
    'R-nvim/R.nvim',
    lazy = false,
    opts = {
      rconsole_width = 60,
      min_editor_width = 20,
    },
  };

  -- Copilot
  'github/copilot.vim';

  -- Vim-Tmux-Navigator
  'christoomey/vim-tmux-navigator'
})
