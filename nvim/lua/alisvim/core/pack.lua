local function installed_plugin_names()
    local names = {}
    for _, pkg in ipairs(vim.pack.get(nil, { info = false })) do
        if pkg.spec and pkg.spec.name then
            table.insert(names, pkg.spec.name)
        end
    end
    table.sort(names)
    return names
end

vim.api.nvim_create_user_command("PackAdd", function(opts)
    vim.pack.add(opts.fargs)
end, { nargs = "+", desc = "Add plugins (:PackAdd user/repo1 user/repo2)" })

-- Pack Delete and Update cmds are built-in
vim.api.nvim_create_user_command("PackDel", function(opts)
    vim.pack.del(opts.fargs)
end, {
    nargs = "+",
    complete = function()
        return installed_plugin_names()
    end,
    desc = "Delete plugins (:PackDel plugin1 plugin2)",
})

vim.api.nvim_create_user_command("PackClean", function()
    vim.cmd("packdel ++all")
end, { desc = "Delete all inactive plugins" })

vim.api.nvim_create_user_command("PackUpdate", function(opts)
	-- checks if any argument is passed
    if opts.args:match("%S") then
		-- update only specified plugins
        local plugins = vim.split(opts.args, "%s+", { trimempty = true })
        vim.pack.update(plugins)
    else
        -- update all
        vim.pack.update()
    end
end, {
    nargs = "*",
    complete = function()
        return installed_plugin_names()
    end,
    desc = "Update all plugins or specific ones"
})
