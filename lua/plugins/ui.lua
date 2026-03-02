return {
  -- ── Tema: Oxocarbon ──────────────────────────────────────────────────
  {
    "nyoom-engineering/oxocarbon.nvim",
    priority = 1000,
    config = function()
      vim.opt.background = "dark"
      vim.cmd.colorscheme("oxocarbon")
    end,
  },

  -- Temas extra opcionales (descomenta para usar)
  -- { "folke/tokyonight.nvim",  priority = 900, opts = { style = "night" } },
  -- { "catppuccin/nvim",        name = "catppuccin", priority = 900 },
  -- { "rebelot/kanagawa.nvim",  priority = 900 },

  -- ── Lualine ──────────────────────────────────────────────────────────
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        theme                = "auto",
        globalstatus         = true,
        component_separators = { left = "", right = "" },
        section_separators   = { left = "", right = "" },
      },
      sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch", "diff", "diagnostics" },
        lualine_c = { { "filename", path = 1 } },
        lualine_x = { "encoding", "fileformat", "filetype" },
        lualine_y = { "progress" },
        lualine_z = { "location" },
      },
    },
  },

  -- ── Neo-tree ─────────────────────────────────────────────────────────
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    opts = {
      close_if_last_window = true,
      window = {
        width    = 30,
        position = "left",
      },
      filesystem = {
        filtered_items = {
          hide_dotfiles   = false,
          hide_gitignored = false,
        },
        follow_current_file = { enabled = true },
      },
      buffers = {
        follow_current_file = { enabled = true },
      },
    },
  },

  -- ── Minimap (codewindow) ─────────────────────────────────────────────
  {
    "gorbit99/codewindow.nvim",
    config = function()
      local cw = require("codewindow")
      cw.setup({
        auto_enable    = false,
        window_border  = "rounded",
        minimap_width  = 15,
        width_multiplier = 4,
        exclude_filetypes = {
          "help", "neo-tree", "lazy", "mason", "Trouble",
        },
      })
    end,
  },

  -- ── Notificaciones bonitas ───────────────────────────────────────────
  {
    "rcarriga/nvim-notify",
    opts = {
      stages   = "fade_in_slide_out",
      timeout  = 3000,
      render   = "compact",
      max_width = 50,
    },
    init = function()
      vim.notify = require("notify")
    end,
  },

  -- ── Which-key (ayuda de atajos) ───────────────────────────────────────
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts  = { delay = 500 },
  },

  -- ── Indent guides ───────────────────────────────────────────────────
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    opts = {
      indent = { char = "│" },
      scope  = { enabled = true },
    },
  },

  -- ── Tabs / bufferline ───────────────────────────────────────────────
  {
    "akinsho/bufferline.nvim",
    dependencies = "nvim-tree/nvim-web-devicons",
    opts = {
      options = {
        diagnostics              = "nvim_lsp",
        always_show_bufferline   = false,
        offsets = {
          { filetype = "neo-tree", text = "File Explorer", highlight = "Directory", text_align = "left" },
        },
      },
    },
  },

  -- ── Dashboard ───────────────────────────────────────────────────────
  {
    "nvimdev/dashboard-nvim",
    event  = "VimEnter",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      theme = "doom",
      config = {
        header = {
          "",
          "  ██████╗ ██████╗ ███████╗███╗   ██╗ ██████╗██╗      █████╗ ██╗    ██╗",
          " ██╔═══██╗██╔══██╗██╔════╝████╗  ██║██╔════╝██║     ██╔══██╗██║    ██║",
          " ██║   ██║██████╔╝█████╗  ██╔██╗ ██║██║     ██║     ███████║██║ █╗ ██║",
          " ██║   ██║██╔═══╝ ██╔══╝  ██║╚██╗██║██║     ██║     ██╔══██║██║███╗██║",
          " ╚██████╔╝██║     ███████╗██║ ╚████║╚██████╗███████╗██║  ██║╚███╔███╔╝",
          "  ╚═════╝ ╚═╝     ╚══════╝╚═╝  ╚═══╝ ╚═════╝╚══════╝╚═╝  ╚═╝ ╚══╝╚══╝",
          "",
        },
        center = {
          { icon = "  ", desc = "Find file       ", key = "f", action = "Telescope find_files" },
          { icon = "  ", desc = "Recent files    ", key = "r", action = "Telescope oldfiles" },
          { icon = "  ", desc = "Live grep       ", key = "g", action = "Telescope live_grep" },
          { icon = "  ", desc = "Config          ", key = "c", action = "edit $MYVIMRC" },
          { icon = "󰒲  ", desc = "Lazy            ", key = "l", action = "Lazy" },
          { icon = "  ", desc = "Quit            ", key = "q", action = "qa" },
        },
        footer = { "", "  OpenClaw dev environment" },
      },
    },
  },
}
