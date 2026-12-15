-- Restore last cursor position when opening a file
local cursor_group =
  vim.api.nvim_create_augroup("remember_cursor", { clear = true })

vim.api.nvim_create_autocmd("BufReadPost", {
  group = cursor_group,
  callback = function()
    local line = vim.fn.line("'\"")
    if line > 0 and line <= vim.fn.line("$") then
      vim.cmd('normal! g`"')
    end
  end,
})

-- Create a group so autocommands don't duplicate
local tab_adjustments =
  vim.api.nvim_create_augroup("TabAdjustments", { clear = true })

vim.api.nvim_create_autocmd("FileType", {
  callback = function()
    vim.opt_local.formatoptions:remove({ "r", "o" })
  end,
})

-- Web Development & C++ llvm style, 2 spaces
vim.api.nvim_create_autocmd("FileType", {
  group = tab_adjustments,
  pattern = {
    "html",
    "css",
    "javascript",
    "typescript",
    "javascriptreact",
    "typescriptreact",
    "lua",
    "ruby",
    "yml",
    "yaml",
    "xml",
    "json",
    "cpp",
    "c",
    "objc",
    "objcpp",
    "markdown",
  },
  callback = function()
    vim.bo.tabstop = 2
    vim.bo.shiftwidth = 2
    vim.bo.softtabstop = 2
    vim.bo.expandtab = true
  end,
})

-- Automatically initialize and save folds
vim.api.nvim_create_autocmd("FileType", {
  callback = function(args)
    local lang = vim.treesitter.language.get_lang(vim.bo[args.buf].filetype)
    local has_parser = lang and pcall(vim.treesitter.get_parser, args.buf, lang)

    if has_parser then
      vim.opt_local.foldmethod = "expr"
      vim.opt_local.foldexpr = "v:lua.vim.treesitter.foldexpr()"
    else
      vim.opt_local.foldmethod = "indent"
    end
  end,
})

vim.api.nvim_create_autocmd({ "BufWinLeave", "BufWinEnter" }, {
  pattern = "*",
  callback = function(args)
    if vim.bo[args.buf].buftype ~= "" or vim.fn.bufname(args.buf) == "" then
      return
    end

    if args.event == "BufWinLeave" then
      vim.cmd("silent! mkview")
    else
      vim.cmd("silent! loadview")
    end
  end,
})

-- Prevent file creation for sensitive information
vim.api.nvim_create_autocmd({ "BufReadPre", "BufNewFile" }, {
  pattern = { "C:/Users/ruido/Secure/*", "C:/Users/ruido/Secure/**" },
  callback = function()
    vim.opt_local.swapfile = false
    vim.opt_local.backup = false
    vim.opt_local.writebackup = false
    vim.opt_local.undofile = false
  end,
})

-- Filter certain error messages in healthcheck
vim.api.nvim_create_autocmd("FileType", {
  pattern = "checkhealth",
  callback = function()
    vim.bo.modifiable = true

    vim.cmd([[
      silent! g/Graphics protocol: not supported by this terminal/d
      silent! g/Win32-OpenSSH lacks ControlMaster/d
      silent! g/Lockfile is absent, plugin directory is present/d
      silent! g/found existing packages at/d
    ]])
  end,
})
