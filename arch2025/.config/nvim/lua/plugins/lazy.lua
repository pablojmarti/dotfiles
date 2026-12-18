return {
  { 
    "HiPhish/rainbow-delimiters.nvim"
  },
  {
    "oskarnurm/koda.nvim",
    lazy = false, -- make sure we load this during startup if it is your main colorscheme
    priority = 1000, -- make sure to load this before all the other start plugins
    config = function()
      -- require("koda").setup({ transparent = true })
      vim.cmd("colorscheme koda-moss")
    end,
  },
  {
    "axsaucedo/neovim-power-mode",
    config = function()
      require("power-mode").setup({
        particles = { preset = "disintegrate" },
        shake = { mode = "none" },
        combo = {
          position = "bottom-right",
        },
        fire_wall = {
          enabled = true,         -- true | false
          bottom_offset = 2,       -- rows to skip at bottom (statusline/cmdline)
          max_rows = 5,            -- maximum fire height in rows
        },
      })
    end,
  },
  {
    "saxon1964/neovim-tips",
    version = "*", -- Only update on tagged releases
    lazy = false,  -- Load on startup for daily tip
    dependencies = {
      "MunifTanjim/nui.nvim",
      -- OPTIONAL: Choose your preferred markdown renderer (or omit for raw markdown)
      "MeanderingProgrammer/render-markdown.nvim", -- Clean rendering
      -- OR: "OXY2DEV/markview.nvim", -- Rich rendering with advanced features
    },
    opts = {
      -- OPTIONAL: Daily tip mode (default: 1)
      daily_tip = 1,  -- 0 = off, 1 = once per day, 2 = every startup
      -- OPTIONAL: Bookmark symbol (default: "🌟 ")
      bookmark_symbol = "🌟 ",
    },
    init = function()
      -- OPTIONAL: Change to your liking or drop completely
      -- The plugin does not provide default key mappings, only commands
      local map = vim.keymap.set
      map("n", "<leader>nto", ":NeovimTips<CR>", { desc = "Neovim tips", silent = true })
      map("n", "<leader>ntb", ":NeovimTipsBookmarks<CR>", { desc = "Bookmarked tips", silent = true })
      map("n", "<leader>nte", ":NeovimTipsEdit<CR>", { desc = "Edit your Neovim tips", silent = true })
      map("n", "<leader>nta", ":NeovimTipsAdd<CR>", { desc = "Add your Neovim tip", silent = true })
      map("n", "<leader>nth", ":help neovim-tips<CR>", { desc = "Neovim tips help", silent = true })
      map("n", "<leader>ntr", ":NeovimTipsRandom<CR>", { desc = "Show random tip", silent = true })
      map("n", "<leader>ntp", ":NeovimTipsPdf<CR>", { desc = "Open Neovim tips PDF", silent = true })
    end
  },
  {
    "sphamba/smear-cursor.nvim",
    opts = {},
  },
  {'akinsho/toggleterm.nvim', version = "*", config = true },
  {
    "nvim-lualine/lualine.nvim",
    optional = true,
    event = "VeryLazy",
    opts = function(_, opts)
      table.insert(opts.sections.lualine_x, 3, {
        function()
          return require("pomodoro").get_pomodoro_status("🍅❌","🍅","☕")
        end,
      })
    end,
  },
  {
    "nvim-tree/nvim-tree.lua",
    version = "*",
    lazy = false,
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    config = function()
      require("nvim-tree").setup {}
    end,
  },
  -- lazy.nvim
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    opts = {
      -- add any options here
    },
    dependencies = {
      -- if you lazy-load any plugin below, make sure to add proper `module="..."` entries
      "MunifTanjim/nui.nvim",
      -- OPTIONAL:
      --   `nvim-notify` is only needed, if you want to use the notification view.
      --   If not available, we use `mini` as the fallback
      "rcarriga/nvim-notify",
    }
  },
  {
    'nvimdev/dashboard-nvim',
    event = 'VimEnter',
    config = function()
      require('dashboard').setup {
        config = {
          theme = 'doom',
        }
      }
    end,
    dependencies = { {'nvim-tree/nvim-web-devicons'}}
  },
  {
    "nvim-telescope/telescope.nvim",
    version = "0.2.*", -- 0.1.x calls nvim-treesitter's removed ft_to_lang (breaks with treesitter `main`)
    dependencies = {
      {"nvim-lua/plenary.nvim"}
    }
  },
  {
    'nvim-treesitter/nvim-treesitter',
    dependencies = { 'neovim-treesitter/treesitter-parser-registry' },
    lazy = false,
    build = ':TSUpdate',
  },
  { "nvim-lua/plenary.nvim", lazy = true },

  { "mbbill/undotree" },
  { "tpope/vim-fugitive" },
  {
    -- Colours uncommitted changes (e.g. Claude's edits via avante) inside the buffer itself
    "lewis6991/gitsigns.nvim",
    opts = {
      linehl = true,    -- tint changed lines
      word_diff = true, -- highlight the changed words
    },
  },
  {
    "yetone/avante.nvim",
    event = "VeryLazy",
    version = false, -- avante recommends tracking latest, not tagged releases
    build = "make",
    opts = {
      -- Runs Claude Code via ACP (claude-agent-acp), so it uses the `claude` CLI login
      -- (Pro/Max subscription). Keep ANTHROPIC_API_KEY unset or it bills the API instead.
      provider = "claude-code",
      behaviour = {
        -- avante's default is true, which auto-approves every edit and command
        auto_approve_tool_permissions = false,
      },
      selector = {
        provider = "telescope", -- default "native" = vim.ui.select's numbered list
      },
      acp_providers = {
        ["claude-code"] = {
          command = "claude-agent-acp",
          args = {},
          env = {
            NODE_NO_WARNINGS = "1",
            HOME = os.getenv("HOME"), -- needed for the adapter to find the CLI login
            PATH = os.getenv("PATH"),
            ACP_PATH_TO_CLAUDE_CODE_EXECUTABLE = vim.fn.exepath("claude"),
            ACP_PERMISSION_MODE = "default", -- avante's default is "bypassPermissions"
          },
        },
      },
    },
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      { "ColinKennedy/mega.cmdparse", dependencies = { "ColinKennedy/mega.logging" } },
      "nvim-telescope/telescope.nvim",
      "hrsh7th/nvim-cmp",
      "nvim-tree/nvim-web-devicons",
      "MeanderingProgrammer/render-markdown.nvim",
    },
  },
  { "neovim/nvim-lspconfig" },
  { "williamboman/mason.nvim" },
  { "williamboman/mason-lspconfig.nvim" },
  { "hrsh7th/nvim-cmp" },
  { "hrsh7th/cmp-nvim-lsp" },
  { "hrsh7th/cmp-buffer" },
  { "hrsh7th/cmp-cmdline" },
  { "saadparwaiz1/cmp_luasnip" },
  { "neovim/nvim-lspconfig" },
  { "L3MON4D3/LuaSnip" },
}
