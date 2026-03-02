return {
  -- ── Mason (instalador de LSP, linters, formatters) ───────────────────
  {
    "williamboman/mason.nvim",
    build = ":MasonUpdate",
    opts  = { ui = { border = "rounded" } },
  },

  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      ensure_installed = {
        -- Web core
        "html",        -- HTML
        "cssls",       -- CSS
        "ts_ls",       -- TypeScript / JavaScript (NestJS)
        "eslint",      -- Linting JS/TS
        -- Vue
        "volar",       -- Vue Language Server (reemplaza Vetur)
        -- PHP / Laravel
        "intelephense",
        -- Lua (para editar la propia config de nvim)
        "lua_ls",
        -- Python
        "pyright",
        -- Docker
        "dockerls",
        "docker_compose_language_service",
        -- YAML / JSON (configs)
        "yamlls",
        "jsonls",
        -- SQL (básico)
        "sqls",
        -- Bash
        "bashls",
      },
      automatic_installation = true,
    },
  },

  -- ── nvim-lspconfig ───────────────────────────────────────────────────
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "hrsh7th/cmp-nvim-lsp",
      { "folke/neodev.nvim", opts = {} },   -- mejora para Lua config
    },
    config = function()
      local lspconfig    = require("lspconfig")
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      -- Keymaps al adjuntar LSP
      local on_attach = function(_, bufnr)
        local map = function(keys, func, desc)
          vim.keymap.set("n", keys, func, { buffer = bufnr, desc = "LSP: " .. desc })
        end
        map("gd",         vim.lsp.buf.definition,       "Go to definition")
        map("gD",         vim.lsp.buf.declaration,      "Go to declaration")
        map("gi",         vim.lsp.buf.implementation,   "Go to implementation")
        map("gr",         require("telescope.builtin").lsp_references, "References")
        map("K",          vim.lsp.buf.hover,            "Hover docs")
        map("<C-k>",      vim.lsp.buf.signature_help,   "Signature help")
        map("<leader>rn", vim.lsp.buf.rename,           "Rename")
        map("<leader>ca", vim.lsp.buf.code_action,      "Code action")
        map("<leader>D",  vim.lsp.buf.type_definition,  "Type definition")
        map("<leader>ds", require("telescope.builtin").lsp_document_symbols,  "Document symbols")
        map("<leader>ws", require("telescope.builtin").lsp_workspace_symbols, "Workspace symbols")
      end

      -- Helper
      local function setup(name, opts)
        opts = opts or {}
        opts.on_attach    = on_attach
        opts.capabilities = capabilities
        lspconfig[name].setup(opts)
      end

      -- ── Servidores ──
      setup("html")
      setup("cssls")
      setup("eslint")
      setup("pyright")
      setup("dockerls")
      setup("docker_compose_language_service")
      setup("yamlls")
      setup("jsonls")
      setup("sqls")
      setup("bashls")

      -- TypeScript / NestJS
      setup("ts_ls", {
        settings = {
          typescript = {
            inlayHints = {
              includeInlayParameterNameHints = "all",
              includeInlayFunctionParameterTypeHints = true,
            },
          },
        },
      })

      -- Vue (Volar) — Takeover mode con TypeScript
      setup("volar", {
        filetypes = { "typescript", "javascript", "javascriptreact", "typescriptreact", "vue" },
        init_options = {
          vue = { hybridMode = false },
        },
      })

      -- PHP / Laravel (Intelephense)
      setup("intelephense", {
        settings = {
          intelephense = {
            stubs = {
              "apache", "bcmath", "bz2", "calendar", "Core", "curl", "date",
              "dom", "filter", "gd", "gettext", "gmp", "hash", "iconv", "intl",
              "json", "libxml", "mbstring", "mcrypt", "memcached", "mhash", "mysql",
              "mysqli", "mysqlnd", "openssl", "openssl", "pcre", "PDO", "pdo_mysql",
              "pgsql", "Phar", "posix", "readline", "redis", "Reflection", "regex",
              "session", "SimpleXML", "soap", "SPL", "SQLite", "standard", "sysvmsg",
              "sysvshm", "tokenizer", "xml", "xdebug", "Xdebug", "xmlwriter",
              "yaml", "zip", "zlib",
              -- Laravel stubs
              "laravel",
            },
          },
        },
      })

      -- Lua (config de nvim)
      setup("lua_ls", {
        settings = {
          Lua = {
            diagnostics = { globals = { "vim" } },
            workspace   = { checkThirdParty = false },
            telemetry   = { enable = false },
          },
        },
      })

      -- Diagnóstico UI
      vim.diagnostic.config({
        virtual_text  = { prefix = "●" },
        signs         = true,
        underline     = true,
        update_in_insert = false,
        severity_sort = true,
        float = {
          border = "rounded",
          source = "always",
        },
      })
    end,
  },

  -- ── Completado (nvim-cmp) ─────────────────────────────────────────────
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "hrsh7th/cmp-cmdline",
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
      "rafamadriz/friendly-snippets",
    },
    config = function()
      local cmp     = require("cmp")
      local luasnip = require("luasnip")

      require("luasnip.loaders.from_vscode").lazy_load()

      cmp.setup({
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },
        window = {
          completion    = cmp.config.window.bordered(),
          documentation = cmp.config.window.bordered(),
        },
        mapping = cmp.mapping.preset.insert({
          ["<C-k>"]     = cmp.mapping.select_prev_item(),
          ["<C-j>"]     = cmp.mapping.select_next_item(),
          ["<C-b>"]     = cmp.mapping.scroll_docs(-4),
          ["<C-f>"]     = cmp.mapping.scroll_docs(4),
          ["<C-Space>"] = cmp.mapping.complete(),
          ["<C-e>"]     = cmp.mapping.abort(),
          ["<CR>"]      = cmp.mapping.confirm({ select = true }),
          ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_next_item()
            elseif luasnip.expand_or_jumpable() then
              luasnip.expand_or_jump()
            else
              fallback()
            end
          end, { "i", "s" }),
          ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_prev_item()
            elseif luasnip.jumpable(-1) then
              luasnip.jump(-1)
            else
              fallback()
            end
          end, { "i", "s" }),
        }),
        sources = cmp.config.sources({
          { name = "nvim_lsp", priority = 1000 },
          { name = "luasnip",  priority = 800 },
          { name = "buffer",   priority = 500 },
          { name = "path",     priority = 250 },
        }),
      })
    end,
  },

  -- ── Conform (formateo) ───────────────────────────────────────────────
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    keys = {
      { "<leader>cf", function() require("conform").format({ async = true }) end, desc = "Format buffer" },
    },
    opts = {
      formatters_by_ft = {
        lua         = { "stylua" },
        javascript  = { "prettier" },
        typescript  = { "prettier" },
        vue         = { "prettier" },
        css         = { "prettier" },
        html        = { "prettier" },
        json        = { "prettier" },
        yaml        = { "prettier" },
        markdown    = { "prettier" },
        php         = { "pint" },     -- Laravel Pint
        sql         = { "sqlfluff" },
        python      = { "black" },
        sh          = { "shfmt" },
      },
      format_on_save = {
        timeout_ms = 500,
        lsp_format = "fallback",
      },
    },
  },

  -- ── Mason-tool-installer (linters/formatters extra) ──────────────────
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      ensure_installed = {
        "stylua",       -- Lua formatter
        "prettier",     -- JS/TS/Vue/CSS/HTML formatter
        "eslint_d",     -- Fast ESLint
        "pint",         -- Laravel PHP formatter
        "black",        -- Python formatter
        "shfmt",        -- Shell formatter
        "sqlfluff",     -- SQL formatter/linter
        "hadolint",     -- Dockerfile linter
      },
    },
  },
}
