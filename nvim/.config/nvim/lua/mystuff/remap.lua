vim.g.mapleader = " "
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)

-- Move visual selection up and down
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

-- Keep cursor in the same spot when using J
vim.keymap.set("n", "J", "mzJ`z")

-- Keep cursor centered when using Ctrl U & D
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "<C-d>", "<C-d>zz")

-- Do the same for find next/previous
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- greatest remap ever - paste over selection but keep prev selection in buffer
vim.keymap.set("x", "<leader>p", "\"_dP")

-- search text selected in visual mode, preserving paste register
vim.keymap.set("v", "//", function()
    local mode = vim.api.nvim_get_mode()["mode"]
    local thing = ""
    if mode == "v" then
        local region = vim.fn.getregion(vim.fn.getpos('v'), vim.fn.getpos('.'),
        {
            type = 'v',
            exclusive = false,
        })
        thing = table.concat(region, "\n")
    elseif mode == "V" then
        local cur = vim.api.nvim_win_get_cursor(0)
        local lines = vim.api.nvim_buf_get_lines(0, cur[1]-1, cur[1], false)
        thing = lines[1]
    end

    local esc = vim.api.nvim_replace_termcodes('<Esc>', true, false, true)
    vim.api.nvim_feedkeys(esc, "nx", false)
    local search = vim.api.nvim_replace_termcodes('/\\V' .. thing .. '<CR>', true, false, true)
    vim.api.nvim_feedkeys(search, "n", false)
end)

-- replace selected text exactly
vim.keymap.set("v", "/r", "y:%s/\\<<C-R>\"\\>/")

-- Move between splits easier
vim.keymap.set("n", "<C-j>", "<C-w><C-j>")
vim.keymap.set("n", "<C-k>", "<C-w><C-k>")
vim.keymap.set("n", "<C-l>", "<C-w><C-l>")
vim.keymap.set("n", "<C-h>", "<C-w><C-h>")

-- my very own parameter swap!
vim.keymap.set("n", "<leader>s", ":Swap<CR>")
