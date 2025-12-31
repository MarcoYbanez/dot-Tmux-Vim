
return {
  {
    "zbirenbaum/copilot.lua",
    cmd = "Copilot",
    event = "InsertEnter",
    opts = {
      panel = {
        auto_refresh = false,
        keymap = {
          accept = "<CR>",
          jump_prev = "[[",
          jump_next = "]]",
          refresh = "gr",
          open = "<leader>cp",
        },
      },
      suggestion = {
        auto_trigger = true,
        keymap = {
          accept = "<M-l>",
          prev = "<M-[>",
          next = "<M-]>",
          dismiss = "<C-]>",
        },
      },
      filetypes = {
        yaml = false,
        markdown = false,
        help = false,
        gitcommit = false,
        gitrebase = false,
        hgcommit = false,
        svn = false,
        cvs = false,
        ["."] = false,
      },
    },
		config = function(_, opts)
      -- Initialize Copilot with options
      require("copilot").setup(opts)

      -- Add keymap for Copilot panel
      vim.keymap.set("n", "<leader>cp", function()
        vim.cmd("Copilot panel")
      end, { desc = "Open Copilot Panel" })
    end,
  },
}

