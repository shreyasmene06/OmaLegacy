-- Keymap to open terminal in the current file's directory
vim.keymap.set("n", "<leader>th", function()
  -- This gets the folder of the current file
  local dir = vim.fn.expand("%:p:h")
  -- This opens the terminal in that folder using Snacks (LazyVim standard)
  require("snacks").terminal(nil, { cwd = dir })
end, { desc = "Terminal (File Directory)" })
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Duplicate lines with Ctrl+Alt+Shift+Arrow
-- Normal mode
vim.keymap.set("n", "<C-M-S-Down>", "yyp", { desc = "Duplicate Line Down" })
vim.keymap.set("n", "<C-M-S-Up>", "yyP", { desc = "Duplicate Line Up" })

-- Visual mode
vim.keymap.set("v", "<C-M-S-Down>", "y'>p", { desc = "Duplicate Selection Down" })
vim.keymap.set("v", "<C-M-S-Up>", "y'<P", { desc = "Duplicate Selection Up" })