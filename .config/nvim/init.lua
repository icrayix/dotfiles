-- Requires Neovim 0.12+ (vim.pack). Keymaps follow the Zed vim keymap
-- (.config/zed/keymap.json), Zed being the daily editor.

vim.g.mapleader = " "
vim.g.maplocalleader = " "

local o = vim.opt
o.number         = true
o.relativenumber = true
o.cursorline     = true
o.winborder      = "rounded"
o.signcolumn     = "yes"
o.mouse          = "a"
o.undofile       = true
o.ignorecase     = true
o.smartcase      = true
o.inccommand     = "split"
o.splitright     = true
o.splitbelow     = true
o.expandtab      = true
o.shiftwidth     = 2
o.tabstop        = 2
o.wrap           = false
o.scrolloff      = 8
o.timeoutlen     = 400
o.confirm        = true
o.completeopt    = "menuone,noselect,popup,fuzzy"
o.autocomplete   = true

-- No clipboard=unnamedplus: it stalls over SSH and on headless boxes.

o.path:append("**")
o.wildmode = "longest:full,full"
if vim.fn.executable("rg") == 1 then
  o.grepprg = "rg --vimgrep --smart-case"
  o.grepformat = "%f:%l:%c:%m"
end

-- Revisions are pinned in nvim-pack-lock.json; commit it.

vim.pack.add({
  { src = "https://github.com/0x96f-org/0x96f.nvim" },
  { src = "https://github.com/stevearc/oil.nvim" },
  { src = "https://github.com/nvim-mini/mini.nvim" },
})

require("0x96f").setup()
vim.cmd.colorscheme("0x96f")

-- Pickers and :grep shell out to rg, which skips hidden files (most of a
-- dotfiles repo) unless its config says otherwise.
vim.env.RIPGREP_CONFIG_PATH = vim.fn.stdpath("config") .. "/rgrc"

local pick = require("mini.pick")
pick.setup()
require("mini.extra").setup()

require("oil").setup({ view_options = { show_hidden = true } })

require("mini.surround").setup()
require("mini.ai").setup()
require("mini.pairs").setup()

-- Hunk nav on ]c/[c like Zed. Its gh/gH apply/reset maps are off because gh is
-- "line start" here.
require("mini.diff").setup({
  view = { style = "sign" },
  mappings = {
    apply = "", reset = "", textobject = "",
    goto_first = "[C", goto_prev = "[c", goto_next = "]c", goto_last = "]C",
  },
})

local map = vim.keymap.set

map("i", "jk", "<Esc>", { desc = "Normal mode" })

map({ "n", "i", "v" }, "<C-s>", "<cmd>write<cr><esc>", { desc = "Write" })

map("n", "<Esc>", "<cmd>nohlsearch<cr>")
map("t", "<Esc><Esc>", "<C-\\><C-n>")

map("n", "<leader>f", pick.builtin.files,                            { desc = "File picker" })
map("n", "<leader>F", function()
  pick.builtin.files(nil, { source = { cwd = vim.fn.expand("%:p:h") } })
end,                                                                 { desc = "Files (buffer dir)" })
map("n", "<leader>b", pick.builtin.buffers,                          { desc = "Buffer picker" })
map("n", "<leader>j", MiniExtra.pickers.commands,                    { desc = "Command palette" })
map("n", "<leader>/", pick.builtin.grep_live,                        { desc = "Global search" })
map("n", "<leader>'", pick.builtin.resume,                           { desc = "Last picker" })
map("n", "<leader>?", MiniExtra.pickers.commands,                    { desc = "Command palette" })

map("n", "<leader>e", "<cmd>Oil<cr>",              { desc = "File explorer" })
map("n", "<leader>c", "gcc", { remap = true,        desc = "Toggle comment" })
map("v", "<leader>c", "gc",  { remap = true,        desc = "Toggle comment" })

map({ "n", "v" }, "<leader>y", '"+y', { desc = "Yank to clipboard" })
map({ "n", "v" }, "<leader>Y", '"+y', { desc = "Yank to clipboard" })
map({ "n", "v" }, "<leader>P", '"+P', { desc = "Paste from clipboard" })

map("n", "<leader>w", "<C-w>w", { desc = "Next window" })

map("n", "gh", "^",                         { desc = "Goto line start" })
map("n", "gl", "$",                         { desc = "Goto line end" })
map("n", "gs", "_",                         { desc = "Goto first non-blank" })
map("n", "ga", "<C-^>",                     { desc = "Goto alternate file" })
map("n", "gt", "H",                         { desc = "Goto window top" })
map("n", "gb", "L",                         { desc = "Goto window bottom" })
map("n", "g.", "<C-i>",                     { desc = "Jump forward" })

-- The maps below shadow built-in Vim motions.

-- Shadows ge (end of previous word).
map("n", "ge", "G",                         { desc = "Goto last line" })

-- Shadows gn (select next match, dot-repeatable) and gp (paste, cursor after).
map("n", "gn", "<cmd>bnext<cr>",            { desc = "Next buffer" })
map("n", "gp", "<cmd>bprevious<cr>",        { desc = "Previous buffer" })

-- Shadow H/L (window top/bottom, still on gt/gb) and Q (replay last macro).
map("n", "L", "<cmd>bnext<cr>",             { desc = "Next buffer" })
map("n", "H", "<cmd>bprevious<cr>",         { desc = "Previous buffer" })
map("n", "Q", "<cmd>bdelete<cr>",           { desc = "Close buffer" })

-- Shadows % (jump to matching bracket). The bundled matchit plugin loads after
-- init.lua and would remap %, so it's disabled.
vim.g.loaded_matchit = 1
map("n", "%", "ggVG",                       { desc = "Select all" })

-- Helix uses gc, which 0.12 needs for comments.
map("n", "gz", "M",                         { desc = "Goto window center" })

map("n", "]q", "<cmd>cnext<cr>", { desc = "Next quickfix" })
map("n", "[q", "<cmd>cprev<cr>", { desc = "Prev quickfix" })

map("n", "]<space>", "o<Esc>k", { desc = "Blank line below" })
map("n", "[<space>", "O<Esc>j", { desc = "Blank line above" })

map("n", "-", "<cmd>Oil<cr>", { desc = "Parent dir" })

map("n", "zc", "zz", { desc = "Center cursor line" })

-- Zed indents with a single < / >, giving up the operator form (>ip etc.).
map("n", ">", ">>")
map("n", "<", "<<")
map("v", "<", "<gv")
map("v", ">", ">gv")
map("v", "J", ":m '>+1<cr>gv=gv")
map("v", "K", ":m '<-2<cr>gv=gv")

vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function() vim.hl.on_yank() end,
})

vim.api.nvim_create_autocmd("BufReadPost", {
  callback = function(ev)
    local ft = vim.bo[ev.buf].filetype
    if ft == "gitcommit" or ft == "gitrebase" then return end
    local mark = vim.api.nvim_buf_get_mark(ev.buf, '"')
    if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(ev.buf) then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*.typ",
  callback = function(ev)
    local text = table.concat(vim.api.nvim_buf_get_lines(ev.buf, 0, -1, false), "\n") .. "\n"
    local res = vim.system({ "typstyle" }, { stdin = text }):wait()
    if res.code ~= 0 or res.stdout == text then return end
    local view = vim.fn.winsaveview()
    vim.api.nvim_buf_set_lines(ev.buf, 0, -1, false, vim.split(res.stdout:gsub("\n$", ""), "\n"))
    vim.fn.winrestview(view)
  end,
})

-- nvim only starts treesitter for a few filetypes itself; use any parser that's
-- installed (Arch ships many system-wide), else keep regex syntax.
vim.api.nvim_create_autocmd("FileType", {
  callback = function(ev) pcall(vim.treesitter.start, ev.buf) end,
})
vim.treesitter.language.register("bash", "sh")
