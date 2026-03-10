-- install plugins
vim.pack.add({
  { src = "https://github.com/bluz71/vim-moonfly-colors", name = "moonfly" },
  { src = "https://github.com/nvim-mini/mini.nvim" },
  { src = "https://github.com/neovim/nvim-lspconfig" },
})

-- theme
vim.cmd("colorscheme moonfly")

-- basic options
vim.o.clipboard = "unnamedplus" -- use system clipboard
vim.o.cmdheight = 0 -- make the thing at the bottom smaller

-- lsp
vim.lsp.enable('clangd')
vim.lsp.enable('pyright')
vim.lsp.enable('black')

-- setup and configure plugins
require('mini.basics').setup() -- reasonable defaults
require('mini.extra').setup() -- extends other mini plugins
require('mini.pairs').setup() -- match brackets () {} []
require('mini.completion').setup() -- auto complete
require('mini.files').setup() -- file tree
require('mini.pick').setup() -- pickers (like telescope)
require('mini.diff').setup() -- highlight modified lines

-- basic keymaps
vim.keymap.set('n', '<leader><space>', MiniPick.builtin.files)
vim.keymap.set('n', '<leader>g', MiniPick.builtin.grep_live)
vim.keymap.set('n', '<leader>e', MiniFiles.open)
vim.keymap.set('n', 'gd', vim.lsp.buf.definition)
vim.keymap.set('n', '<leader>cd', vim.diagnostic.open_float)

-- use tab for both auto-complete and snippets
local map_multistep = require('mini.keymap').map_multistep
map_multistep({ 'i', 's' }, '<Tab>',   { 'vimsnippet_next', 'pmenu_next' })
map_multistep({ 'i', 's' }, '<S-Tab>', { 'vimsnippet_prev', 'pmenu_prev' })

-- get better CR behavior with auto-complete
_G.cr_action = function()
  -- If there is selected item in popup, accept it with <C-y>
  if vim.fn.complete_info()['selected'] ~= -1 then return '\25' end
  -- Fall back to plain `<CR>`. You might want to customize according
  -- to other plugins. For example if 'mini.pairs' is set up, replace
  -- next line with `return MiniPairs.cr()`
  return MiniPairs.cr()
  -- return '\r'
end

vim.keymap.set('i', '<CR>', 'v:lua.cr_action()', { expr = true })
