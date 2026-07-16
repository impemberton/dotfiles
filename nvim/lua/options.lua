local toggle_diagnostics = true
local diagnostic_setup = {
  virtual_text = {
    severity = {
      max = vim.diagnostic.severity.WARN,
    },
  },
  virtual_lines = {
    severity = {
      min = vim.diagnostic.severity.ERROR,
    },
  },
  underline = true
}

-- startup cmds
vim.cmd("set expandtab")
vim.cmd("set tabstop=2")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")
vim.cmd("set relativenumber")
vim.cmd("tnoremap <Esc> <C-\\><C-n>")

vim.g.mapleader = " "

--keymapping
vim.keymap.set("n", "<F5>", ":w | :term python %<CR>")
vim.keymap.set("n", "<F6>", ":bd!<CR>")
vim.keymap.set("n", "<leader>l", ":bn<CR>")
vim.keymap.set("n", "<leader>h", ":bp<CR>")
vim.keymap.set("n", "<leader>n", function()
  toggle_diagnostics = not toggle_diagnostics
  if toggle_diagnostics then
    vim.diagnostic.config(diagnostic_setup)
  else
    vim.diagnostic.config({ virtual_text = false, virtual_lines = false, underline = false })
  end
end)

vim.diagnostic.config(diagnostic_setup)
