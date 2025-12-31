return
{
  "MagicDuck/grug-far.nvim",
				config = function()
						require("grug-far").setup()
				end,
  opts = { headerMaxWidth = 80,
				enginePaths = {
								["ast-grep"] = "/usr/local/bin/ast-grep",
				},
				},
  cmd = "GrugFar",
  keys = {
    {
      "<leader>sr",
      function()
        local grug = require("grug-far")
        local ext = vim.bo.buftype == "" and vim.fn.expand("%:e")
        grug.open({
          transient = true,
          prefills = {
						paths = vim.fn.expand("%"),  -- restrict to current file
          },
        })
      end,
      mode = { "n", "v" },
      desc = "Search and Replace",
    },
  },
}

