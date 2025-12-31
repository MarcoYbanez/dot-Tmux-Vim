return {
  "folke/snacks.nvim",
  keys = {
    {
      "<leader>e",
      function()
        require("snacks").explorer({ reveal = true })
      end,
      desc = "Explorer (Snacks, reveal current file)",
    },
  },
  opts = {
    explorer = {
      filesystem = {
        use_gitignore = false, -- 👈 CRITICAL: don't hide gitignored files
        filtered_items = {
          hide_gitignored = false, -- show them always
        },
      },
    },
    picker = {
      sources = {
        explorer = {
          hidden = true,  -- Show hidden files by default
          ignored = true, -- Show gitignored files by default
          win = {
            list = {
              wo = {
                number = true,
                relativenumber = true,
              },
            },
          },
        },
      },
    },
  },
}

