vim.opt.number = true

vim.opt.relativenumber = true
-- Remove background colors for a transparent look

vim.opt.wrap = false
vim.opt.termguicolors = true
vim.cmd("colorscheme catppuccin")

vim.pack.add({
  { src = "https://github.com/neovim/nvim-lspconfig" }, -- LSP configs
  { src = "https://github.com/nvim-treesitter/nvim-treesitter" }, -- Syntax/parser
})

vim.lsp.config("lua_ls", {
    settings = {
        Lua = {
            diagnostics = {
                globals = { "vim" },
            },
            telemetry = {
                enable = false,
            },
        },
    },
})

vim.diagnostic.config({
    virtual_text = true,
    signs = true,
    underline = true,
    severity_sort = true,

    float = {
        border = "rounded",
        source = "if_many",
    },

    update_in_insert = true,
})

vim.lsp.config("rust_analyzer", {
    cmd = {
        "rust-analyzer",
    },

    filetypes = {
        "rust",
    },

    root_markers = {
        "Cargo.toml",
        "Cargo.lock",
        ".git",
    },
})

vim.lsp.config("roslyn", {
    cmd = {
        "roslyn-language-server",
        "--stdio",
    },
    filetypes = {
        "cs",
    },
    root_markers = {
        "*.sln",
        "*.slnx",
        "*.csproj",
        ".git",
    },
})

vim.lsp.config("ts_ls", {})

vim.lsp.config("jsonls", {})

vim.lsp.enable({
    "lua_ls",
    "rust_analyzer",
    "roslyn",
    "ts_ls",
    "jsonls",
})

