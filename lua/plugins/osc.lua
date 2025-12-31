return {
  "ojroques/nvim-osc52",
  event = "VeryLazy",
  config = function()
    local osc52 = require("osc52")

    osc52.setup {
      max_length = 0,   -- 0 = unlimited
      silent = true,    -- suppress messages
      trim = false,     -- preserve trailing newlines/spaces
    }

    -- Automatically send OSC52 for every yank (including visual) seamlessly.
    local function osc_yank()
      local ev = vim.v.event
      if ev.operator ~= "y" then
        return
      end
      local reg = ev.regname == "" and '"' or ev.regname

      -- Copy yanked text via OSC52 using plugin helper
      osc52.copy_register(reg)

      -- Mirror into system clipboards (+ and *) so local desktop pastes work
      local text = vim.fn.getreg(reg)
      if text and #text > 0 then
        vim.fn.setreg("+", text)
        vim.fn.setreg("*", text)
      end
    end

    vim.api.nvim_create_autocmd("TextYankPost", { callback = osc_yank })

    -- No custom keymaps: default y/yy/yw/yap/Vy etc. all trigger OSC52 now.
  end,
}
