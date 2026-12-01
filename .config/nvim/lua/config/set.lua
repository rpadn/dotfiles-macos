vim.filetype.add({
    extension = {
        templ = "templ",
    }
})

vim.opt.nu = true
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.smartindent = true
vim.opt.wrap = false

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.config/nvim/.undodir"
vim.opt.undofile = true

vim.opt.hlsearch = true
vim.opt.incsearch = true
vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.termguicolors = true

vim.opt.title = true
vim.opt.titlestring = "nvim - %{getcwd()}"

vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.isfname:append("@-@")

vim.opt.updatetime = 50
vim.opt.colorcolumn = "80"

-- Disable marks in shared files. Default was
-- vim.opt.shada = "!,'100,<50,s10,h,r/tmp/,r/private/"
vim.opt.shada = "!,'0,<50,s10,h,r/tmp/,r/private/"

-- disable right-click for mouse (modal menu)
vim.opt.mousemodel = "extend"

-- Allow local .nvim.lua
vim.opt.exrc = true

vim.g.netrw_browse_split = 0
vim.g.netrw_banner = 0
vim.g.netrw_winsize = 25
