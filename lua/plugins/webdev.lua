return {
  -- ── Vue ──────────────────────────────────────────────────────────────
  -- nvim-ts-autotag ya incluido en editor.lua (cierra tags Vue/HTML)
  -- ts-context-commentstring en editor.lua (comentarios <!-- --> en Vue)

  -- ── NestJS / TypeScript herramientas extra ────────────────────────────
  {
    "dmmulroy/ts-error-translator.nvim",  -- Errores TS legibles
    opts = { auto_override_publish_diagnostics = true },
  },

  -- ── Laravel / PHP ────────────────────────────────────────────────────
  {
    "adalessa/laravel.nvim",
    dependencies = {
      "nvim-telescope/telescope.nvim",
      "tpope/vim-dotenv",
      "MunifTanjim/nui.nvim",
      "nvimtools/none-ls.nvim",
    },
    cmd  = { "Laravel" },
    keys = {
      { "<leader>la", "<cmd>Laravel artisan<cr>",  desc = "Artisan" },
      { "<leader>lr", "<cmd>Laravel routes<cr>",   desc = "Routes" },
      { "<leader>lm", "<cmd>Laravel related<cr>",  desc = "Related files" },
    },
    event = { "VeryLazy" },
    opts  = {
      lsp_server  = "intelephense",
      features    = { null_ls = { enable = true } },
    },
  },

  -- Blade syntax (Laravel templates)
  {
    "jwalton512/vim-blade",
    ft = { "blade" },
  },

  -- ── PostgreSQL / DB ───────────────────────────────────────────────────
  {
    "tpope/vim-dadbod",
    dependencies = {
      {
        "kristijanhusak/vim-dadbod-ui",
        keys = {
          { "<leader>db", "<cmd>DBUIToggle<cr>",         desc = "Toggle DB UI" },
          { "<leader>df", "<cmd>DBUIFindBuffer<cr>",     desc = "Find DB buffer" },
          { "<leader>dr", "<cmd>DBUIRenameBuffer<cr>",   desc = "Rename DB buffer" },
        },
        init = function()
          vim.g.db_ui_use_nerd_fonts = 1
          vim.g.db_ui_save_location  = vim.fn.expand("~/.local/share/db_ui")
        end,
      },
      {
        "kristijanhusak/vim-dadbod-completion",
        ft = { "sql", "mysql", "plsql" },
        init = function()
          vim.api.nvim_create_autocmd("FileType", {
            pattern = { "sql", "mysql", "plsql" },
            callback = function()
              require("cmp").setup.buffer({
                sources = { { name = "vim-dadbod-completion" } },
              })
            end,
          })
        end,
      },
    },
    cmd = { "DB", "DBUI", "DBUIToggle" },
  },

  -- ── Docker ───────────────────────────────────────────────────────────
  -- dockerls y docker_compose_language_service ya en lsp.lua
  -- Sintaxis Dockerfile via treesitter (dockerfile en ensure_installed)

  {
    "dgrbrady/nvim-docker",  -- UI para gestionar contenedores
    dependencies = { "nvim-lua/plenary.nvim", "MunifTanjim/nui.nvim" },
    keys = {
      { "<leader>dc", "<cmd>lua require('nvim-docker').containers()<cr>",  desc = "Docker containers" },
      { "<leader>di", "<cmd>lua require('nvim-docker').images()<cr>",      desc = "Docker images" },
    },
  },

  -- ── REST Client (para probar APIs de NestJS/Laravel) ─────────────────
  {
    "rest-nvim/rest.nvim",
    ft   = { "http" },
    keys = {
      { "<leader>rr", "<cmd>Rest run<cr>",         desc = "Run REST request" },
      { "<leader>rl", "<cmd>Rest run last<cr>",    desc = "Run last REST request" },
    },
    opts = {
      result = {
        behavior = { formatters = { json = "jq", html = function(body) return vim.fn.system({ "tidy", "-i", "-q", "-" }, body) end } },
      },
    },
  },

  -- ── CSS / Tailwind ────────────────────────────────────────────────────
  {
    "hrsh7th/cmp-nvim-lsp",  -- ya incluido, pero Tailwind necesita:
    enabled = false,          -- placeholder para el orden
  },
  {
    "roobert/tailwindcss-colorizer-cmp.nvim",
    opts = { color_square_width = 2 },
    config = function(_, opts)
      require("tailwindcss-colorizer-cmp").setup(opts)
    end,
  },

  -- ── Package.json helper (versiones de npm) ────────────────────────────
  {
    "vuki656/package-info.nvim",
    dependencies = { "MunifTanjim/nui.nvim" },
    ft = { "json" },
    keys = {
      { "<leader>ns", "<cmd>lua require('package-info').show()<cr>",          desc = "Show package versions" },
      { "<leader>nc", "<cmd>lua require('package-info').hide()<cr>",          desc = "Hide package versions" },
      { "<leader>nu", "<cmd>lua require('package-info').update()<cr>",        desc = "Update package" },
      { "<leader>nd", "<cmd>lua require('package-info').delete()<cr>",        desc = "Delete package" },
      { "<leader>ni", "<cmd>lua require('package-info').install()<cr>",       desc = "Install new package" },
      { "<leader>np", "<cmd>lua require('package-info').change_version()<cr>",desc = "Change package version" },
    },
    opts = { colors = { up_to_date = "#3C4048", outdated = "#d19a66" } },
  },

  -- ── Dotenv ─────────────────────────────────────────────────────────
  {
    "ellisonleao/dotenv.nvim",
    opts = { enable_on_load = true },
  },

  -- ── Markdown preview ─────────────────────────────────────────────────
  {
    "iamcco/markdown-preview.nvim",
    build  = function() vim.fn["mkdp#util#install"]() end,
    ft     = { "markdown" },
    keys   = {
      { "<leader>mp", "<cmd>MarkdownPreviewToggle<cr>", desc = "Markdown preview" },
    },
  },
}
