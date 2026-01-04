-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.keymap.set("i", "jk", "<Esc>", { desc = "Escape insert mode" })
vim.keymap.set("t", "jk", "<C-\\><C-n>", { desc = "Escape terminal mode" })



local dap = require("dap")
local dapui = require("dapui")

vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint)
vim.keymap.set("n", "<leader>dc", dap.continue)
vim.keymap.set("n", "<leader>do", dap.step_over)
vim.keymap.set("n", "<leader>di", dap.step_into)
vim.keymap.set("n", "<leader>dr", dap.repl.open)
vim.keymap.set("n", "<leader>du", dapui.toggle)

vim.keymap.set("n", "<leader>ae", ":Copilot enable<CR>")
vim.keymap.set("n", "<leader>ad", ":Copilot disable<CR>")
vim.keymap.set("i", "<C-l>", 'copilot#Accept("")', {
  expr = true,
  replace_keycodes = false,
})
