-- Core Settings
require("alisvim.core.options")
require("vim._core.ui2").enable({
    msg = { targets = { progress = "msg" } }
})
require("alisvim.core.filetypes")
require("alisvim.core.autocmds")
require("alisvim.core.keymaps")
require("alisvim.core.pack")

vim.cmd.colorscheme "alistheme"

-- Plugin Settings
require("alisvim.plugins.mini")
require("alisvim.plugins.treesitter")
require("alisvim.plugins.bars")
require("alisvim.plugins.dashboard")
require("alisvim.plugins.interface")
require("alisvim.plugins.nvim-tree")
require("alisvim.plugins.telescope")
require("alisvim.plugins.completion")
require("alisvim.plugins.lsp")
require("alisvim.plugins.diagnostics")
require("alisvim.plugins.editing")
require("alisvim.plugins.git")
require("alisvim.plugins.debug")
