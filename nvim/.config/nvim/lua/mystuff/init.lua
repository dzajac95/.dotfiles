require("mystuff.remap")
require("mystuff.set")
require("mystuff.func")
require("mystuff.filetype")
require("mystuff.swap")
require("mystuff.lsp")

-- Bootstrap lazy vim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("mystuff.lazy")
