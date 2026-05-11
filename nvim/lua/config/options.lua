local opt = vim.opt

opt.shell = "/bin/bash"

opt.guifont = "Hack Nerd Font:h19"

opt.number = true
opt.relativenumber = true
opt.cursorline = true

opt.expandtab = true
opt.softtabstop = 2
opt.shiftwidth = 2
opt.tabstop = 2

opt.wrap = false

opt.mouse = "a"
opt.updatetime = 300
opt.encoding = "UTF-8"
opt.termguicolors = true

opt.completeopt = { "menuone", "noinsert", "noselect" }
opt.shortmess:append("c")

opt.signcolumn = "yes"
opt.scrolloff = 4
opt.splitright = true
opt.splitbelow = true
opt.ignorecase = true
opt.smartcase = true
opt.undofile = true

vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function()
    vim.highlight.on_yank({ timeout = 200 })
  end,
})
