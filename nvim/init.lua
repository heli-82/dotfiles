vim.g.mapleader = " "
vim.g.maplocalleader = " "

--this thing ruins telescope
vim.cmd("autocmd BufReadPre,BufNewFile * let b:did_ftplugin = 1")
vim.cmd("filetype plugin off")

vim.opt.fillchars = { eob = " " }
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.smarttab = true
vim.opt.expandtab = true
vim.o.smartindent = true
vim.opt.autoindent = true
vim.opt.softtabstop = 0
vim.opt.preserveindent = true
vim.opt.eol = true
vim.opt.relativenumber = true
vim.opt.number = true
vim.opt.wrap = true
vim.opt.scrolloff = 999
vim.opt.signcolumn = "yes"
vim.opt.hlsearch = false
vim.opt.cursorline = true
vim.opt.cursorlineopt = "number"

vim.diagnostic.config({ virtual_text = false })
--setting up lazy.nvim
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    local lazyrepo = "https://github.com/folke/lazy.nvim.git"
    local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
    if vim.v.shell_error ~= 0 then
        vim.api.nvim_echo({
            { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
            { out,                            "WarningMsg" },
            { "\nPress any key to exit..." },
        }, true, {})
        vim.fn.getchar()
        os.exit(1)
    end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    --themes
    {
        'projekt0n/github-nvim-theme',
        name = 'github-theme',
        lazy = false,    -- make sure we load this during startup if it is your main colorscheme
        priority = 1000, -- make sure to load this before all the other start plugins
        config = function()
            require('github-theme').setup({
                -- ...
            })
        end,
    },
    {
        "catppuccin/nvim",
        name = "catppuccin",
        priority = 1025
    },
    {
        "rebelot/kanagawa.nvim",
        lazy = false,
        priority = 1024,
        config = function()
            local transparent = true
            local color_overrides = {}
            if transparent then
                color_overrides = { theme = { all = { ui = { bg_gutter = "NONE" } } } }
            end
            require("kanagawa").setup({
                transparent = transparent,
                compile = false,
                undercurl = false,
                commentStyle = { italic = false, bold = false },
                keywordStyle = { italic = false, bold = false },
                statementStyle = { italic = false, bold = false },
                colors = color_overrides,
                overrides = function(colors)
                    return {
                        ["Boolean"] = { bold = false },
                        ["Todo"] = { bold = false },
                        ["@variable.builtin"] = { italic = false },
                        ["@string.escape"] = { bold = false },
                        ["@keyword.operator"] = { bold = false },
                        ["@comment.error"] = { bold = false },
                        ["@comment.warning"] = { bold = false },
                        ["@comment.note"] = { bold = false },
                        ["Conceal"] = { bold = false },
                        ["CursorLineNr"] = { bold = false },
                        ["CurSearch"] = { bold = false },
                        ["MatchParen"] = { bold = false },
                        ["ModeMsg"] = { bold = false },
                        ["FloatTitle"] = { bold = false },
                        ["Title"] = { bold = false },
                        ["LinePad"] = { fg = colors.theme.ui.nontext, bg = colors.theme.ui.bg_gutter },
                        ["FloatBorder"] = { fg = colors.theme.ui.float.fg_border, bg = "NONE" },
                        ["CmdlineCommand"] = { fg = colors.theme.diag.warning, bg = colors.theme.ui.bg },
                        ["Pmenu"] = { bg = colors.theme.ui.bg_m3 },
                        ["PmenuSbar"] = { bg = colors.theme.ui.bg_m1 },
                        ["PmenuThumb"] = { bg = colors.theme.term[9] },
                        ["PmenuSel"] = { bg = colors.theme.bg_visual },
                        ["NormalFloat"] = { bg = not transparent and colors.theme.ui.float.bg or "NONE" },
                        ["IndentWhitespace"] = { fg = "#303030" },
                    }
                end,
            })
            local termcolors = {
                "#282A2E",
                "#A54242",
                "#8C9440",
                "#DE935F",
                "#5F819D",
                "#85678F",
                "#5E8D87",
                "#707880",
                "#373B41",
                "#FF5555",
                "#B5BD68",
                "#F0C674",
                "#81A2BE",
                "#B294BB",
                "#8ABEB7",
                "#C5C8C6",
            }
            for i, color in ipairs(termcolors) do
                vim.g["terminal_color_" .. i - 1] = color
            end
        end,
    },

    --QoL
    {
        "arnamak/stay-centered.nvim"
    },
    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        init = function()
            vim.o.timeout = true
            vim.o.timeoutlen = 600
            require("which-key").setup({})
        end,
    },
    {
        "akinsho/toggleterm.nvim",
        keys = {
            { "<C-\\>", desc = "Toggle Terminal" },
        },
        opts = {
            autochdir = true,
            open_mapping = "<C-\\>",
            direction = "float",
            shade_terminals = false,
        }
    },
    {
        "shortcuts/no-neck-pain.nvim",
        lazy = false,
        keys = {
            { "<leader>x", "<cmd>NoNeckPain<cr>", desc = "Center Screen" }
        },
        config = function()
            require("no-neck-pain").setup({
                buffers = {
                    right = {
                        enabled = false,
                    },
                },
            })
            vim.cmd("NoNeckPain")
        end
        --[[opts = {

		},]]
    },
    {
        "windwp/nvim-autopairs",
        event = "InsertEnter",
        config = true,
    },
    {
        "folke/todo-comments.nvim",
        dependencies = { "nvim-lua/plenary.nvim" },
        opts = {
            signs = true,
            keywords = {
                ERROR = {
                    icon = " ",
                    color = "error",
                    alt = { "ISSUE", "FUCK" },
                },
                TODO = {
                    icon = " ",
                    color = "info",
                    alt = { "NOTE" },
                },
                FIX = {
                    icon = " ",
                    color = "warning",
                    alt = { "WARN", "FIXME" },
                },
            },
            color = {
                error = { "DiagnosticError" },
                warning = { "DiagnosticWarning" },
                info = { "DiagnosticInfo" },
            },
            highlight = {
                keyword = "wide",
                after = "fg",
            },
        },
    },

    --UI
    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = true,
        opts = {
            options = {
                theme = "auto",
                refresh = { statusline = 1000, tabline = 1000, winbar = 1000 },
                section_separators = { left = "", right = "" },
                component_separators = { left = "", right = "" },
            },
            sections = {
                lualine_a = { "mode" },
                lualine_b = { "filename" },
                lualine_c = { "diff" },

                lualine_x = {},
                lualine_y = { { "require'lsp-status'.status()" }, "diagnostics", "branch" },
                lualine_z = { "location" },
            },
        },
    },
    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons", -- not strictly required, but recommended
            "MunifTanjim/nui.nvim",
            -- {"3rd/image.nvim", opts = {}}, -- Optional image support in preview window: See `# Preview Mode` for more information
        },
        keys = {
            { "<leader>e", "<cmd>Neotree float<cr>", desc = "File explorer" }
        }
    },
    {
        "lewis6991/gitsigns.nvim",
        config = true,
    },

    --movement
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    {
        'nvim-telescope/telescope.nvim',
        tag = '0.1.8',
        dependencies = { 'nvim-lua/plenary.nvim' },
        keys = {
            { "<leader>F", desc = "Find Git Files" },
            { "<leader>f", desc = "Find All Files" },
            { "<leader>/", desc = "Find Text" },
            { "<leader>s", desc = "Local Symbols" },
            { "<leader>S", desc = "Global Symbols" },
            { "<leader>d", desc = "Local Diagnostics" },
            { "<leader>D", desc = "Global Diagnostics" },
            { "<leader>q", "<cmd>TodoTelescope<cr>",            desc = "Quickfix Menu" },
            { "<leader>r", "<cmd>Telescope lsp_references<cr>", desc = "Look for references" }
        },
        config = function()
            require("telescope").setup {
                defaults = {
                    --[[layout_config = {
                        width = 0.9,
                        height = 0.9,
                        preview_width = 0.5,
                    },]]
                    file_ignore_patterns = {
                        ".*import", ".*png"
                    },
                    --layout_strategy = "horizontal",
                    layout_strategy = "vertical",
                    wrap_results = true,
                },
            }
            require("telescope").load_extension("fzf")
            local builtin = require("telescope.builtin")
            vim.api.nvim_set_hl(0, "TelescopeBorder", { link = "FloatBorder" })
            vim.keymap.set("n", "<leader>F", builtin.git_files, {})
            vim.keymap.set("n", "<leader>f", builtin.find_files, {})
            vim.keymap.set("n", "<leader>/", builtin.live_grep, {})
            vim.keymap.set("n", "<leader>s", builtin.lsp_document_symbols, {})
            vim.keymap.set("n", "<leader>S", builtin.lsp_workspace_symbols, {})
            vim.keymap.set("n", "<leader>d", function()
                builtin.diagnostics({
                    bufnr = 0,
                    severity_bound = 0,
                    initial_mode = "normal",
                })
            end, {})
            vim.keymap.set("n", "<leader>D", function()
                builtin.diagnostics({
                    initial_mode = "normal",
                })
            end, {})
        end,
    },
    {
        "ahmedkhalf/project.nvim",
        dependencies = { "nvim-telescope/telescope.nvim" },
        keys = {
            { "<leader>p", desc = "Pick Project" },
        },
        -- Manual mode doesn't automatically change your root directory, so you have
        -- the option to manually do so using `:ProjectRoot` command.
        manual_mode = false,

        -- Methods of detecting the root directory. **"lsp"** uses the native neovim
        -- lsp, while **"pattern"** uses vim-rooter like glob pattern matching. Here
        -- order matters: if one is not detected, the other is used as fallback. You
        -- can also delete or rearangne the detection methods.
        detection_methods = { "lsp", "pattern" },

        -- All the patterns used to detect root dir, when **"pattern"** is in
        -- detection_methods
        patterns = { ".git", "_darcs", ".hg", ".bzr", ".svn", "Makefile", "package.json" },

        -- Table of lsp clients to ignore by name
        -- eg: { "efm", ... }
        ignore_lsp = {},

        -- Don't calculate root dir on specific directories
        -- Ex: { "~/.cargo/*", ... }
        exclude_dirs = { "*/build/*", "*/.cargo/*" },

        -- Show hidden files in telescope
        show_hidden = false,

        -- When set to false, you will get a message when project.nvim changes your
        -- directory.
        silent_chdir = true,

        -- What scope to change the directory, valid options are
        -- * global (default)
        -- * tab
        -- * win
        scope_chdir = 'global',

        -- Path where project.nvim will store the project history for use in
        -- telescope
        datapath = vim.fn.stdpath("data"),
        config = function()
            require("project_nvim").setup()
            require("telescope").load_extension("projects")
            vim.keymap.set("n", "<leader>p", require("telescope").extensions.projects.projects)
        end
    },
    {
        "ThePrimeagen/harpoon",
        branch = "harpoon2",
        requires = { "nvim-lua/plenary.nvim" },
        keys = {
            { "<leader>ba", desc = "Add buffer to harpoon" },
            { "<leader>bb", desc = "Seek harpoon buffers" },
            { "<leader>bc", desc = "Remove buffer from harpoon" },
            { "<leader>bp", desc = "Previous harpoon buffer" },
            { "<leader>bn", desc = "Next harpoon buffer" },
        },
        config = function()
            local harpoon = require("harpoon")
            harpoon:setup({
                settings = { save_on_ui_close = true, save_on_toggle = true },
            })
            vim.keymap.set("n", "<leader>ba", function() harpoon:list():add() end)
            vim.keymap.set("n", "<leader>bb",
                function()
                    harpoon.ui:toggle_quick_menu(harpoon:list(), {
                        --border = require("globals").border_chars,
                        title = " Harpoon ",
                        title_pos = "center",
                    })
                end)
            vim.keymap.set("n", "<leader>bc", function() harpoon:list():remove() end)
            vim.keymap.set("n", "<leader>bp", function() harpoon:list():prev() end)
            vim.keymap.set("n", "<leader>bn", function() harpoon:list():next() end)
            local keys = "1234567890"
            for i = 1, #keys do
                local key = keys:sub(i, i)
                vim.keymap.set("n", string.format("<C-%s>", key), function()
                    harpoon:list():select(i)
                end)
            end
            harpoon:extend({
                UI_CREATE = function(cx)
                    for i = 1, #keys do
                        local key = keys:sub(i, i)
                        vim.keymap.set("n", key, function()
                            harpoon:list():select(i)
                        end, { buffer = cx.bufnr })
                    end
                    vim.keymap.set("n", "<C-v>", function()
                        harpoon.ui:select_menu_item({ vsplit = true })
                    end, { buffer = cx.bufnr })
                    vim.keymap.set("n", "<C-s>", function()
                        harpoon.ui:select_menu_item({ split = true })
                    end, { buffer = cx.bufnr })
                end,
            })
        end,
    },
    {
        "xiaoshihou514/squirrel.nvim",
        keys = {
            { "ga", desc = "Hop linewise" },
            { "gA", desc = "Hop" },
        },
        config = function()
            vim.keymap.set({ "n", "x" }, "gA", require("squirrel.hop").hop_linewise)
            vim.keymap.set({ "n", "x" }, "ga", require("squirrel.hop").hop)
        end,
    },
    {
        "wstucco/c3.nvim",
        config = function()
            require("c3")
        end,
    },
    {
        "lukas-reineke/indent-blankline.nvim",
        main = "ibl",
        opts = {
            scope = { enabled = false },
            indent = { char = "│" },
        },
    },
    {
        "kylechui/nvim-surround",
        config = true,
    },
    {
        "tommcdo/vim-exchange",
        -- cxx: exchange line
        -- cx<motion>: exchange motion
        -- X: exchange selection
        -- cxc: clear exchange
    },

    --LSP
    {
        "nvim-treesitter/nvim-treesitter",
        dependencies = { "HiPhish/nvim-ts-rainbow2" },
        opts = function(_, opts)
            opts.rainbow = {
                enable = true,
                query = "rainbow-parens",
                strategy = require("ts-rainbow").strategy.global,
            }
        end,
    },
    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "williamboman/mason-lspconfig.nvim",
            "williamboman/mason.nvim",
            "hrsh7th/cmp-nvim-lsp",
        },
        lazy = false,
        keys = {
            { "<leader>w", "<cmd>Format<cr>",               desc = "Format" },
            { "<leader>W", "<cmd>Format<cr><cmd>write<cr>", desc = "Format & Write" }
        },
        opts = {
            inlay_hints = { enabled = true },
        },
        config = function()
            require("mason").setup()
            require("mason-lspconfig").setup({
                automatic_enable = false,
                ensure_installed = { "lua_ls" }
            })
            require('lspconfig').cssls.setup {}
            require('lspconfig').html.setup {}
            local capabilities = require("cmp_nvim_lsp").default_capabilities()
            capabilities.textDocument.completion.completionItem.snippetSupport = false
            require("lspconfig").lua_ls.setup({
                on_init = function(client)
                    client.config.settings.Lua = vim.tbl_deep_extend("force",
                        client.config.settings.Lua, {
                            runtime = { version = "LuaJIT" },
                            workspace = {
                                checkThirdParty = false,
                                library = { vim.env.VIMRUNTIME },
                            },
                        })
                end,
                settings = { Lua = {} },
                capabilities = capabilities,
            })
            local lsp_servers = {
                "rust_analyzer",
                "clangd",
                "pylsp",
                "wgsl_analyzer",
                "gopls",
                "zls",
                "html",
                "cssls",
            }
            local lsp_config = require("lspconfig")
            for _, lsp_server in ipairs(lsp_servers) do
                lsp_config[lsp_server].setup({
                    capabilities = capabilities,
                })
            end
            -- require'lspconfig'.qmlls6.setup{}
            vim.api.nvim_create_autocmd("LspAttach", {
                group = vim.api.nvim_create_augroup("UserLspConfig", {}),
                callback = function(ev)
                    local opts = { buffer = ev.buf }
                    vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
                    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
                    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
                    vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
                    vim.keymap.set("n", "gr", vim.lsp.buf.rename, opts)
                    vim.api.nvim_buf_create_user_command(ev.buf, "Format", function(_)
                        vim.lsp.buf.format()
                    end, { desc = "Format current buffer with LSP" })
                end
            })
            require("lspconfig").clangd.setup({
                settings = {
                    clangd = {
                        InlayHints = {
                            Designators = true,
                            Enabled = true,
                            ParameterNames = true,
                            DeducedTypes = true,
                        },
                        fallbackFlags = { "-std=c++20" },
                    },
                }
            })

            vim.api.nvim_create_autocmd("LspAttach", {
                callback = function(args)
                    local client = vim.lsp.get_client_by_id(args.data.client_id)

                    if client and client.server_capabilities.inlayHintProvider then
                        vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
                    end
                end
            })

            require("lspconfig").rust_analyzer.setup({
                settings = {
                    ["rust-analyzer"] = {
                        inlayHints = {
                            bindingModeHints = {
                                enable = false,
                            },
                            chainingHints = {
                                enable = true,
                            },
                            closingBraceHints = {
                                enable = true,
                                minLines = 25,
                            },
                            closureReturnTypeHints = {
                                enable = "never",
                            },
                            lifetimeElisionHints = {
                                enable = "never",
                                useParameterNames = false,
                            },
                            maxLength = 25,
                            parameterHints = {
                                enable = true,
                            },
                            reborrowHints = {
                                enable = "never",
                            },
                            renderColons = true,
                            typeHints = {
                                enable = true,
                                hideClosureInitialization = false,
                                hideNamedConstructor = false,
                            },
                        },
                    }
                }
            })
        end,
    },
    {
        "hrsh7th/nvim-cmp",
        dependencies = { "nvim-tree/nvim-web-devicons", "hrsh7th/cmp-nvim-lsp-signature-help" },
        config = function()
            local cmp = require("cmp")
            local kinds = {
                Field = { " Field", "Identifier" },
                Class = { " Type", "Type" },
                Variable = { "󰽏 Variable", "Statement" },
                Method = { " Method", "Function" },
                Function = { "󰊕 Function", "Function" },
                Enum = { "󰷐 Enum", "Boolean" },
                Keyword = { " Keyword", "Keyword" },
                Constant = { "󰽏 Const", "Boolean" },
                Struct = { " Struct", "Type" },
                Interface = { "󱇯 Trait", "Type" },
                Module = { " Module", "Statement" },
                EnumMember = { "󰷐 Value", "Boolean" },
                File = { " File", "Statement" },
                Snippet = { " Snippet", "Keyword" },
                Value = { "󰎠 Value", "Number" },
                Property = { "󰜢 Field", "Identifier" },
                Reference = { " Reference", "Statement" },
                Text = { " Text", "String" },
                Constructor = " Constructor",
                -- Unit = "",
                -- Color = "󰏘",
                -- Folder = "󰉋",
                -- Event = "",
                -- Operator = "󰆕",
                -- TypeParameter = "󰅲",
            }
            for kind, link in pairs(kinds) do
                vim.api.nvim_set_hl(0, "CmpItemKind" .. kind, { link = link[2] })
            end
            cmp.setup({
                formatting = {
                    format = function(entry, vim_item)
                        local custom = kinds[vim_item.kind]
                        if custom then
                            vim_item.kind = string.format("%-12s", custom[1])
                        else
                            vim_item.kind = string.format("%-12s", vim_item.kind)
                        end
                        if vim_item.abbr then
                            local content = vim_item.abbr
                            local fixed_width = 32
                            if #content > fixed_width then
                                local ellipsis = ""
                                vim_item.abbr = " " ..
                                    vim.fn.strcharpart(content, 0, fixed_width - 1) ..
                                    ellipsis
                            else
                                vim_item.abbr = " " .. string.format("%-32s", content)
                            end
                        end
                        vim_item.menu = ""
                        return vim_item
                    end,
                    fields = {
                        "abbr",
                        "kind",
                    }
                },
                sources = cmp.config.sources({
                    { name = "nvim_lsp" },
                    { name = "buffer" },
                    { name = "nvim_lsp_signature_help" }
                }),
                mapping = cmp.mapping.preset.insert({
                    ["<Enter>"] = cmp.mapping.confirm(),
                    ["<C-l>"] = cmp.mapping.abort(),
                    ["<C-j>"] = cmp.mapping.select_next_item(),
                    ["<C-k>"] = cmp.mapping.select_prev_item(),
                    ["<A-j>"] = cmp.mapping.scroll_docs(6),
                    ["<A-k>"] = cmp.mapping.scroll_docs(-6),
                }),
                window = {
                    completion = {
                        side_padding = 0,
                    },
                    documentation = {
                        max_width = 64,
                        max_height = 16,
                    },
                }
            })
        end
    },
    {
        "aznhe21/actions-preview.nvim",
        keys = {
            { "<leader>a", desc = "Code Actions" },
        },
        config = function()
            require("actions-preview").setup({
                diff = {
                    ctxlen = 2,
                    algorithm = "histogram",
                },
                backend = { "telescope" },
                telescope = {
                    sorting_strategy = "ascending",
                    layout_strategy = "cursor",
                    layout_config = {
                        preview_width = 0.6,
                        width = 0.8,
                        height = 16,
                    },
                },
            })
            vim.keymap.set({ "n", "v" }, "<leader>a", require("actions-preview").code_actions)
        end,
    },
})

vim.cmd("colorscheme kanagawa")
