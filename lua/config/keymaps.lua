-- Show diagnostic under cursor
vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, {
    desc = "Show diagnostic",
})

-- Next diagnostic
vim.keymap.set("n", "]d", function()
    vim.diagnostic.jump({ count = 1 })
end, { desc = "Next diagnostic" })

-- Previous diagnostic
vim.keymap.set("n", "[d", function()
    vim.diagnostic.jump({ count = -1 })
end, { desc = "Previous diagnostic" })

-- Show all diagnostics in quickfix
vim.keymap.set("n", "<leader>q", vim.diagnostic.setqflist)

-- Format current buffer
vim.keymap.set("n", "<leader>f", function()
    vim.lsp.buf.format()
end)
