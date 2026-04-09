-- show relative line numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- prevent the creation of swap files
vim.opt.swapfile = false

vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.tabstop = 4

-- use the system's clipboard for yanking and pasting
-- does require `xclip` when using X11
vim.opt.clipboard = "unnamedplus"

vim.cmd("colo lunaperche")
-- vim.cmd("colo retrobox")

-- allow for local confgs using`./vimrc` files
vim.o.exrc = true
vim.o.secure = true

vim.o.signcolumn = "yes"

vim.g.mapleader = " "
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)
vim.keymap.set("n", "<leader>pw", "<cmd>w<cr>")
vim.keymap.set("n", "<leader>pm", "<cmd>w | mak<cr>")


vim.keymap.set("n", "<leader>pr", function()
  vim.o.background = (vim.o.background == "dark") and "light" or "dark"
end)

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "typst", "nix", "elixir", "lua", "json", "tex", "haskell" },
  callback = function()
    vim.opt_local.shiftwidth = 2
    vim.opt_local.softtabstop = 2
    vim.opt_local.tabstop = 2
  end,
})

vim.pack.add({
  { src = "https://github.com/tpope/vim-surround.git"},
  { src = "https://github.com/nvim-treesitter/nvim-treesitter.git" },
  { src = "https://github.com/nvim-lua/plenary.nvim" },
  { src = "https://github.com/nvim-telescope/telescope.nvim" },
  { src = "https://github.com/nvim-telescope/telescope.nvim" },
  { src = "https://github.com/neovim/nvim-lspconfig", version = "44acfe887d4056f704ccc4f17513ed41c9e2b2e6" },
})

treesitter = require("nvim-treesitter").setup()

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "cpp", "cmake", "typst", "nix", "elixir", "rust", "haskell" },
  callback = function()
    vim.treesitter.start()
    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end,
})

builtin = require("telescope.builtin")
vim.keymap.set("n", "<leader>ff", builtin.find_files, {})
vim.keymap.set("n", "<leader>fb", builtin.buffers, {})

vim.keymap.set("n", "<leader>ps", function()
  vim.lsp.buf.format({})
end, {})

vim.keymap.set("v", "<leader>ps", function()
  vim.lsp.buf.format({})
end, {})

vim.lsp.config('hls', { 
  filetypes = { 'haskell', 'lhaskell', 'cabal' },
  settings = {
    haskell = {
      formattingProvider = 'fourmolu',
    },
  },
})

vim.lsp.config('rust-analyzer', {
  cmd = { 'rust-analyzer' },
  filetypes = { 'rust' },
  root_markers = { 'Cargo.toml', 'Cargo.lock' },
})

vim.lsp.enable('hls')
vim.lsp.enable('rust-analyzer')

vim.diagnostic.config({ virtual_text = true })

vim.keymap.set("n", "<leader>pc", vim.lsp.buf.code_action)
