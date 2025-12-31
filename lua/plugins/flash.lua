return {
  "folke/flash.nvim",
  opts = {
    modes = {
      char = {
        enabled = false, -- <<< disables hijacking of f/F/t/T
      },
    },
  },
  keys = function()
    local flash = require("flash")

    return {
      -- Remove LazyVim defaults
      { "s", false, mode = { "n", "x", "o" } },
      { "S", false, mode = { "n", "x", "o" } },

      -- Restore native s/S
      { "s", "s", mode = "n", remap = true },
      { "S", "S", mode = "n", remap = true },

      -- Flash on f/F (now works properly)
      {
        "t",
        function()
          flash.jump({ search = { mode = "search" } })
        end,
        mode = { "n", "x", "o" },
        desc = "Flash Jump",
      },
      {
        "T",
        function()
          flash.treesitter()
        end,
        mode = { "n", "x", "o" },
        desc = "Flash Treesitter",
      },
    }
  end,
}

