return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim"
    },
    keys = {
      { "<leader>e", "<Cmd>Neotree toggle<CR>", desc = "Toggle Neo-Tree" },
    },
    opts = {}
  },
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    opts = {
      open_mapping = [[<c-\>]],
      direction = "vertical",
      shell = "/usr/bin/fish",
      size = (vim.o.columns * 0.3)
    }
  },
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    opts = {
      formatters_by_ft = {
        python = {
          "ruff_fix",
          "ruff_format",
          "ruff_organize_imports"
        },
      },
      format_on_save = {
        timeout_ms = 500,
        lsp_format = "fallback"
      }
    }
  },
  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = {
      library = {
        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
        { path = "blink.lib",          words = { "blink" } }
      }
    }
  },
}
