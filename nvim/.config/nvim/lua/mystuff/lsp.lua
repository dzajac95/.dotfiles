vim.lsp.config('ty', {
    settings = {
        ty = {}
    }
})
vim.lsp.config('clangd', {})
vim.lsp.config('lua_ls', {
    cmd = { vim.fn.expand("~") .. "/lua-language-server/bin/lua-language-server" },
    settings = {
        Lua = {
            runtime = { version = 'LuaJIT' },
            workspace = { library = { vim.env.VIMRUNTIME }, checkThirdParty = false },
        },
    },
})

vim.lsp.enable('ty')
vim.lsp.enable('clangd')
vim.lsp.enable('lua_ls')
