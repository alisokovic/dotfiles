vim.pack.add({
    "https://github.com/lewis6991/gitsigns.nvim",
    "https://github.com/kdheepak/lazygit.nvim",
})

---- Gitsigns ----
require("gitsigns").setup({
    on_attach = function(bufnr)
        local gs = require("gitsigns")

        local function map(mode, l, r, desc)
            vim.keymap.set(mode, l, r, { buf = bufnr, desc = desc })
        end

        -- Navigation
        map("n", "]h", function()
            if vim.wo.diff then
                vim.cmd.normal({ vim.v.count1 .. "]c", bang = true })
            else
                gs.nav_hunk("next")
            end
        end, "Next hunk")

        map("n", "[h", function()
            if vim.wo.diff then
                vim.cmd.normal({ vim.v.count1 .. "[c", bang = true })
            else
                gs.nav_hunk("prev")
            end
        end, "Previous hunk")

        -- Actions
        map("n", "<leader>hs", gs.stage_hunk, "Stage/unstage hunk")
        map("n", "<leader>hr", gs.reset_hunk, "Reset hunk")

        map("v", "<leader>hs", function()
            gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
        end, "Stage hunk")
        map("v", "<leader>hr", function()
            gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
        end, "Reset hunk")

        map("n", "<leader>hS", gs.stage_buffer, "Stage buffer")
        map("n", "<leader>hR", gs.reset_buffer, "Reset buffer")

        map("n", "<leader>hp", gs.preview_hunk, "Preview hunk")
        map("n", "<leader>hi", gs.preview_hunk_inline, "Preview hunk inline")

        map("n", "<leader>hd", gs.diffthis, "Diff buffer")
        map("n", "<leader>hD", function()
            gs.diffthis("~")
        end, "Diff workspace")

        map("n", "<leader>hb", gs.blame_line, "Blame line")
        map("n", "<leader>hB", gs.blame, "Blame buffer")

        map("n", "<leader>hq", gs.setqflist, "Buffer hunks to qflist")
        map("n", "<leader>hQ", function()
            gs.setqflist("all")
        end, "Workspace hunks to qflist")

        -- Toggles
        map("n", "<leader>hl", gs.toggle_current_line_blame, "Toggle line blame")
        map("n", "<leader>hw", gs.toggle_word_diff, "Toggle word diff")

        -- Text object
        map({ "o", "x" }, "ih", gs.select_hunk, "Select hunk")
    end,
})

---- Lazygit ----
vim.keymap.set("n", "<leader>lg", "<cmd>LazyGit<CR>", { desc = "Open lazygit" })
