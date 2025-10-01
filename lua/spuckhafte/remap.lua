vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>", {
    noremap=true
})


vim.keymap.set("v", "<leader>y", '"+y')

--prev buffer
--vim.keymap.set("n", "<leader>b", ":b#<CR>")

vim.keymap.set("n", "<C-Left>", "b")
vim.keymap.set("v", "<C-Left>", "b")
vim.keymap.set("n", "<C-Right>", "e")
vim.keymap.set("v", "<C-Right>", "e")

vim.keymap.set("n", "h", "0")
vim.keymap.set("n", "l", "$")
vim.keymap.set("v", "l", "$")
vim.keymap.set("n", "L", "$ i <CR>")
vim.keymap.set("n", "<S-Down>", "<leader><CR>")

--move selected text up down with indent
vim.keymap.set("v", "W", ":m '<-2<CR>gv=gv")
vim.keymap.set("v", "S", ":m '>+1<CR>gv=gv")

--basic write
vim.keymap.set("n", "ww", ":w<CR>")
vim.keymap.set("n", "wa", ":wa<CR>")

--basic quit
vim.keymap.set("n", "qq", ":q<CR>")
vim.keymap.set("n","qa", ":qa<CR>")

--null-ing not-useful maps
vim.keymap.set("n", "q", "<Nop>")
vim.keymap.set("n", "s", "<Nop>")
vim.keymap.set("n", "b", "<Nop>")
vim.keymap.set("n", "e", "<Nop>")

--making maps for ":" and "redo" easier
vim.keymap.set("n", ";", ":")
vim.keymap.set("n", "r", "<C-R>")

--find/replace and new line at the bottom
vim.keymap.set("v", "1", ":s/")
vim.keymap.set("n", "'", "Go")

--terminal open/close inside vim
vim.keymap.set("n", "t", "<C-w>s <C-w>r :terminal<CR> a")
vim.keymap.set("t", "<Esc>", "<C-\\><C-n> :q<CR>")

--remapped pane shift cmds
vim.keymap.set("n", "<C-S-Right>", "<C-w>l")
vim.keymap.set("n", "<C-S-Left>", "<C-w>h")
vim.keymap.set("n", "<C-S-Down>", "<C-w>j")
vim.keymap.set("n", "<C-S-Up>", "<C-w>k")

--create vertical/horizontal panes
vim.keymap.set("n", "sv", "<C-w>v")
vim.keymap.set("n", "sh", "<C-w>s")

--nvimtree
vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>", {
    noremap=true
})

local comment_symbols = {
    python = "#",
    lua = "--",
    javascript = "//",
    typescript = "//",
    c = "//",
    cpp = "//",
    java = "//",
    sh = "#",
    bash = "#",
    go = "//",
    rust = "//",
    json = "//",
    html = "<!--", -- symbolic
}

vim.keymap.set("v", "<C-_>", function()
    local ft = vim.bo.filetype
    local literal = comment_symbols[ft] or "#"

    local start_line = vim.fn.line("v")
    local end_line = vim.fn.line(".")
    if start_line > end_line then
        start_line, end_line = end_line, start_line
    end

    local lines = vim.api.nvim_buf_get_lines(0, start_line - 1, end_line, false)
    local pattern = "^%s*" .. vim.pesc(literal) .. "%s?"

    local all_commented = true
    for _, line in ipairs(lines) do
        if not line:find(pattern) then
            all_commented = false
            break
        end
    end

    for i, line in ipairs(lines) do
        if all_commented then
            lines[i] = line:gsub(pattern, "", 1)
        else
            if not line:find(pattern) then
                lines[i] = literal .. " " .. line
            end
        end
    end

    vim.api.nvim_buf_set_lines(0, start_line - 1, end_line, false, lines)
    vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "n", false)
end, { desc = "Toggle comment on selection", silent = true })

