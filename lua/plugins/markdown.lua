require("render-markdown").setup({
    -- Hover/doc popups are markdown in `nofile` buffers. Their size is calculated
    -- in lsp.lua, so leave them alone and only render real files.
    overrides = {
        buftype = {
            nofile = { enabled = false },
        },
    },
})

vim.keymap.set("n", "<leader>um", function()
    require("render-markdown").buf_toggle()
end, { desc = "Markdown: Toggle rendering (buffer)" })
