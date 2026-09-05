vim.cmd([[
    setlocal makeprg=gradle\ run
]])

local root_dir = vim.fs.root(0, { 'gradlew', '.git', 'mvnw' })

if not root_dir then
    return
end

local project_name = vim.fn.fnamemodify(root_dir, ":t")
local workspace_dir = vim.fn.stdpath("cache") .. "/jdtls/" .. project_name

local config = {
    name = "jdtls",
    cmd = {
        "jdtls",
        "-data",
        workspace_dir
    },
    root_dir = root_dir,
    settings = {
        java = {
            format = {
                enabled = true,
                settings = {
                    url = vim.fn.stdpath("config") .. "/lang-servers/intellij-java-google-style.xml",
                    profile = "GoogleStyle",
                },
            },
        }
    },
}
require('jdtls').start_or_attach(config)
