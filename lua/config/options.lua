-- Set a line number
vim.opt.number = true

-- Show commands when typing
vim.opt.showcmd = true

-- Automatically choose the appropriate line endings
vim.opt.fileformats = { "unix", "dos", "mac" }

-- Map jj to close insert mode
vim.keymap.set("i", "jj", "<Esc>", { noremap = true })

-- Set tab length to 4 spaces, and convert tabs into spaces
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- Visual tweaks
vim.api.nvim_set_hl(0, "Normal", { bg = "NONE" })
vim.api.nvim_set_hl(0, "LineNr", { fg = "#FFFF00" })
vim.api.nvim_set_hl(0, "NonText", { fg = "#0000FF" })
vim.opt.termguicolors = true

-- Unhighlight matched search text and exit multicursor mode
vim.keymap.set("n", "<Esc>", function()
  vim.cmd.nohlsearch()

  local ns = vim.api.nvim_get_namespaces()["nvim.multicursor"]
  if ns then
    vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
  end
end, { desc = "Clear search highlighting and multicursors" })

-- reduce visual noise
vim.opt.fillchars = { eob = " " }

-- Set folding options
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99

vim.opt.viewoptions = { "folds", "cursor" }

-- Use PowerShell as Neovim's shell
vim.opt.shell = "pwsh"
vim.opt.shellcmdflag =
  "-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command "
vim.opt.shellcmdflag = vim.opt.shellcmdflag:get()
  .. "$PSStyle.OutputRendering = 'PlainText';"

vim.opt.shellpipe = "2>&1| Out-File -Encoding utf8"
vim.opt.shellredir = "| Out-File -Encoding utf8"
vim.opt.shellquote = ""
vim.opt.shellxquote = ""

-- Show a nerd font icon along with the file name
_G.FileIcon = function()
  local ok, devicons = pcall(require, "nvim-web-devicons")

  if not ok then
    return ""
  end

  local icon = devicons.get_icon(vim.fn.expand("%:t"), nil, { default = true })

  return icon or ""
end

vim.o.statusline = "%{v:lua.FileIcon()} %f %= %l,%c %P"
