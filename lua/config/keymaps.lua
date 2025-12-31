-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- vim.keymap.set("n", "p", '"+p', { noremap = true, silent = true })
-- vim.keymap.set("n", "P", '"+P', { noremap = true, silent = true })

-- Use system clipboard for pasting
vim.keymap.set({ "n", "x" }, "p", '"+p', { desc = "Paste from system clipboard" })
vim.keymap.set({ "n", "x" }, "P", '"+P', { desc = "Paste before from system clipboard" })
vim.keymap.set("n", "dd", '"+dd', { noremap = true })

vim.opt.clipboard = 'unnamedplus'

vim.keymap.set('n', 'd', '"+d', { noremap = true })
vim.keymap.set('v', 'd', '"+d', { noremap = true })
vim.keymap.set('n', 'D', '"+D', { noremap = true })


vim.keymap.set("n", "<leader>se", function()
  require("grug-far").open({ engine = 'astgrep', prefills = { search = vim.fn.expand("<cword>"), paths = vim.fn.fnamemodify(vim.fn.getcwd(), ":h"), } })
end, {
  desc = "Search and Replace Word",
})

vim.keymap.set("n", "<localleader>r", function()
  print("Local Replace triggered")
end, { desc = "My Local Replace" })

vim.keymap.set("n", "<localleader>r", function()
  require("grug-far").get_instance(0):replace()
end, { buffer = true, desc = "GrugFar Replace" })

vim.keymap.set("n", "<C-r>", "<Cmd>redo<CR>", { desc = "Redo" })

local rg_args_all = "--no-ignore --hidden --column --line-number --no-heading --color=always --smart-case"
local rg_args_file_name = "--no-ignore --hidden --column --line-number --no-heading --color=always --smart-case -l"

--
--
-- fzf-lua
--
-- Remove LazyVim’s default mapping for <leader>/
vim.keymap.del("n", "<leader>/")
vim.keymap.del("n", "<leader>sg")
-- vim.keymap.del("n", "gd")
-- vim.keymap.del("n", "gr")
-- vim.keymap.del("n", "gI")

-- Add your own custom search command (using fzf-lua for example)
vim.keymap.set("n", "<leader> ", function()
  require("fzf-lua").live_grep({
		rg_opts = rg_args_all,
		winopts={
						title="Searching in: ~/",
						title_pos="left",
				},
    cwd ="~/",
  })
end, { desc = "Grep (Home directory)" })

vim.keymap.set("n", "<leader> b", function()
		local path = "~/"
  require("fzf-lua").live_grep({

    rg_opts = rg_args_file_name,
		winopts={
						title="Searching in: "..path.." ",
						title_pos="left",
				},
    cwd =path,
  })
end, { desc = "Grep Unique (Home Directory)" })

-- Add your own custom search command (using fzf-lua for example)
vim.keymap.set("n", "<leader>0", function()
		local path = vim.fn.getcwd()
  require("fzf-lua").live_grep({

		rg_opts = rg_args_all,
		winopts={
						title="Searching in: "..path.." ",
						title_pos="left",
				},
    cwd =path,
  })
end, { desc = "Grep (Project start directory)" })

vim.keymap.set("n", "<leader>1", function()
		local path = vim.fn.expand("%:p:h")
  require("fzf-lua").live_grep({

		rg_opts =  rg_args_all,
		winopts={
						title="Searching in: "..path.." ",
						title_pos="left",
				},
    cwd =path,
  })
end, { desc = "Grep (CWD directory)" })

vim.keymap.set("n", "<leader>2", function()
		local cwd = vim.fn.expand("%:p:h")
		local path = vim.fn.fnamemodify(cwd, ":h")
  require("fzf-lua").live_grep({

		rg_opts = rg_args_all,
		winopts={
						title="Searching in: "..path.." ",
						title_pos="left",
				},
    cwd =path,
  })
end, { desc = "Grep (../CWD directory)" })

vim.keymap.set("n", "<leader>3", function()
		local cwd = vim.fn.expand("%:p:h")
		local path = vim.fn.fnamemodify(cwd, ":h:h")
  require("fzf-lua").live_grep({

		rg_opts = rg_args_all,
		winopts={
						title="Searching in: "..path.." ",
						title_pos="left",
				},
    cwd =path,
  })
end, { desc = "Grep (../../CWD directory)" })

-- 
--
--
--
--	File name only
--
--
--
--
--
vim.keymap.set("n", "<leader>!", function()
		local path = vim.fn.expand("%:p:h")
  require("fzf-lua").live_grep({

		rg_opts = rg_args_file_name,
		winopts={
						title="Searching in: "..path.." ",
						title_pos="left",
				},
    cwd =path,
  })
end, { desc = "Grep Unique (CWD directory)" })

vim.keymap.set("n", "<leader>@", function()
		local cwd = vim.fn.expand("%:p:h")
		local path = vim.fn.fnamemodify(cwd, ":h")
  require("fzf-lua").live_grep({

    rg_opts = "--no-ignore --hidden --column --line-number --no-heading --color=always --smart-case -l",
		winopts={
						title="Searching in: "..path.." ",
						title_pos="left",
				},
    cwd =path,
  })
end, { desc = "Grep Unique (../CWD directory)" })

vim.keymap.set("n", "<leader>#", function()
		local cwd = vim.fn.expand("%:p:h")
		local path = vim.fn.fnamemodify(cwd, ":h:h")
  require("fzf-lua").live_grep({

		rg_opts = rg_args_file_name,
		winopts={
						title="Searching in: "..path.." ",
						title_pos="left",
				},
    cwd =path,
  })
end, { desc = "Grep Unique (../../CWD directory)" })


vim.keymap.set("n", "<leader>ft", function()
		require('grug-far').toggle_instance({
				instanceName="far",
				staticTitle="Find and Replace"
		})
end, { desc = "GrugFar Toggle" })


vim.keymap.set("n", "<leader>fw",function()
      require("grug-far").open({
				path = vim.fn.expand("%:p:h"),
				replace = false,
		})
end, { desc = "GrugFar (cwd)" })
