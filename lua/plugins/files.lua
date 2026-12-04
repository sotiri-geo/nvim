local minifiles = require("mini.files")

minifiles.setup({
    content = {
        filter = nil,
        sort = nil,
    },
    windows = {
        -- Max no. columns to show at the same time
        max_number = math.huge,
        -- Whether to show preview of file/directory under cursor
        preview = true,
        width_focus = 30, 
        width_preview = 45,
    },
    mappings = {
        -- Default is `L`. Open the entry under the cursor and close the explorer when it is
        -- a file. Normal mode only (mini.files maps it with `nowait`, buffer-local), so
        -- insert-mode <CR> still makes a newline when creating/renaming entries. Note that
        -- `L` is now unmapped in the explorer and falls back to Vim's "bottom of window".
        go_in_plus = "<CR>",
    },
    options = {
        -- Whether to delete permanently or move into a module-specific trash
        permanent_delete = false,
        use_as_default_explorer = true,
    },
})

-- Map keys dynamically when a mini.files buffer is created
vim.api.nvim_create_autocmd("User", {
    pattern = "MiniFilesBufferCreate",
    callback = function(args)
        local buf_id = args.data.buf_id

        -- mini.animate's cursor/scroll animation looks wrong in the file list, so
        -- opt this buffer out via mini.animate's documented buffer-local disable flag
        vim.b[buf_id].minianimate_disable = true

        -- Helper to scroll active directory list by moving cursor
        local scroll_explorer = function(direction)
            local win = vim.api.nvim_get_current_win()
            local height = vim.api.nvim_win_get_height(win)
            local lines = math.floor(height / 4)
            local key = direction == "down" and "j" or "k"
            -- Move cursor to trigger mini.files update events cleanly
            vim.cmd("normal! " .. lines .. key)
        end

        vim.keymap.set("n", "<C-d>", function() scroll_explorer("down") end, { buffer = buf_id, desc = "Scroll explorer down" })
        vim.keymap.set("n", "<C-u>", function() scroll_explorer("up") end, { buffer = buf_id, desc = "Scroll explorer up" })
    end,
})

