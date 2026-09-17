local map = vim.api.nvim_set_keymap
local opt = {silent = true, noremap = true} 

-- terminal 
map("t", "<ESC>", "<C-\\><C-n>", opt)

-- bufferline
map("n", "<A-h>", "<Cmd>BufferLineCyclePrev<CR>", opt)
map("n", "<A-l>", "<Cmd>BufferLineCycleNext<CR>", opt)
map("n", "<A-w>", "<Cmd>bdelete<CR>", opt)

-- nvim tree
map("n", "<A-t>t", "<Cmd>NvimTreeToggle<CR>", opt)
