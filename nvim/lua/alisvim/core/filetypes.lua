vim.filetype.add({
    filename = { [".env"] = "dosini" },
    pattern = { ["%.env%..*"] = "dosini" },
})
