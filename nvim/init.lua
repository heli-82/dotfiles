vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.cmd("autocmd BufReadPre,BufNewFile * let b:did_ftplugin = 1")
vim.cmd("filetype plugin off")

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", -- latest stable release
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)
if vim.g.neovide then
	vim.o.guifont = "Hack Nerd Font:h14:#h-slight"
end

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
-- vim.opt.list = true
-- vim.opt.listchars = {
-- 	tab = "│ ",
-- 	space = "·",
-- 	trail = "―",
-- }
vim.opt.shortmess = "aoOstTWIcC"
vim.diagnostic.config({ virtual_text = false, underline = true })
--vim.cmd([[match WrongWhitespace /\s\+$/]])
--vim.api.nvim_set_hl(0, "WrongWhitespace", { bg = "#FF0000" })

-- FTPlugin, begone
vim.cmd("autocmd BufReadPre,BufNewFile * let b:did_ftplugin = 1")

vim.keymap.set("n", "<Down>", "gj")
vim.keymap.set("n", "<up>", "gk")

vim.keymap.set("n", "<leader>c", "<cmd>b#|bd#<cr>")
vim.keymap.set("n", "<PageUp>", "<PageUp>zz")
vim.keymap.set("n", "<PageDown>", "<PageDown>zz")

require("lazy").setup({
	{
		name = "bonk",
		dir = "bonk",
		config = function()
			local bonk = require("bonk")
			bonk.setup({
				size = 1
			})
		end
	},
	{
		"jake-stewart/force-cul.nvim",
		config = function()
			require("force-cul").setup()
		end
	},
	{
		"OXY2DEV/markview.nvim",
		lazy = false, -- Recommended
		-- ft = "markdown" -- If you decide to lazy-load anyway

		dependencies = {
			"nvim-treesitter/nvim-treesitter",
			"nvim-tree/nvim-web-devicons"
		}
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
		'arnamak/stay-centered.nvim'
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
		"folke/todo-comments.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = {
			signs = true,
			keywords = {
				ERROR = {
					icon = "🐈",
					color = "error",
					alt = { "ISSUE", "FUCK" },
				}, -- NOTE: where is color back?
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
	--[[{
		"ggandor/leap.nvim",
		config = function()
			local leap = require("leap")
			leap.opts.safe_lables = ""
		end,
		keys = {
			{ "m", "<Plug>(leap)", desc = "Leap" },
			-- { "M",  "<Plug>(leap-backward)",    desc = "Leap Backward" },
			-- { "gm", "<Plug>(leap-from-window)", desc = "Leap Window" },
		}
	},]]
	{
		"stevearc/oil.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		keys = {
			{ "<leader>e", "<cmd>Oil<cr>",    desc = "File Explorer" },
			{ "<leader>E", "<cmd>Oil ./<cr>", desc = "CWD Explorer" },
		},
		opts = {},
	},
	{
		"ahmedkhalf/project.nvim",
		dependencies = { "nvim-telescope/telescope.nvim" },
		keys = {
			{ "<leader>p", desc = "Pick Project" },
		},
		config = function()
			require("project_nvim").setup()
			require("telescope").load_extension("projects")
			vim.keymap.set("n", "<leader>p", require("telescope").extensions.projects.projects)
		end
	},
	--[[
	{
		"j-morano/buffer_manager.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
		keys = {
			{ "<leader>b", desc = "Buffer Quick Menu" },
		},
		config = function()
			require("buffer_manager").setup({})
			vim.keymap.set("n", "<leader>b", require("buffer_manager.ui").toggle_quick_menu)
		end
	},]]
	{
		"tommcdo/vim-exchange",
		-- cxx: exchange line
		-- cx<motion>: exchange motion
		-- X: exchange selection
		-- cxc: clear exchange
	},
	{
		"backdround/global-note.nvim",
		keys = {
			{ "<leader>n", "<cmd>ProjectNote<cr>", desc = "Project Note" },
			{ "<leader>N", "<cmd>GlobalNote<cr>",  desc = "Global Note" },
		},
		config = function()
			local global_note = require("global-note")
			global_note.setup({
				title = "Global Note",
				directory = "~/Projects/Notes",
				filename = "global_note.md",
				command_name = "GlobalNote",
				additional_presets = {
					project = {
						title = "Project Note",
						command_name = "ProjectNote",
						filename = function()
							local repo = vim.system({
								"git",
								"rev-parse",
								"--show-toplevel",
							}, {
								text = true,
							}):wait()
							if repo.stderr ~= "" then
								vim.notify(repo.stderr, vim.log.levels.WARN)
								return nil
							end

							local project_name = vim.fs.basename(repo.stdout:gsub("\n", ""))
							if project_name == nil then
								vim.notify("Unable to get project name ",
									vim.log.levels.WARN)
								return nil
							end

							return project_name .. ".md"
						end,
					}
				},
			})
		end
	},
	{
		"xiaoshihou514/squirrel.nvim",
		keys = {
			{ "ga", desc = "Hop linewise" },
			{ "gA", desc = "Hop" },
		},
		config = function()
			vim.keymap.set({ "n", "x" }, "ga", require("squirrel.hop").hop_linewise)
			vim.keymap.set({ "n", "x" }, "gA", require("squirrel.hop").hop)
		end,
	},
	{
		"nvim-treesitter/nvim-treesitter-textobjects",
		main = "nvim-treesitter.configs",
		opts = {
			textobjects = {
				select = {
					enable = true,
					lookahead = true,
					keymaps = {
						["af"] = { query = "@function.outer", desc = "function" },
						["if"] = { query = "@function.inner", desc = "function" },
						["ac"] = { query = "@class.outer", desc = "type" },
						["ic"] = { query = "@class.inner", desc = "type" },
						["ia"] = { query = "@assignment.lhs", desc = "assignment" },
						["aa"] = { query = "@assignment.rhs", desc = "assignment" },
					},
					include_surrounding_whitespace = true,
				},

			},
		},
	},
	{
		"kylechui/nvim-surround",
		config = true,
	},
	-- {
	-- 	"eoh-bse/minintro.nvim",
	-- 	lazy = false,
	-- 	config = true,
	-- 	priority = 512,
	-- },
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
		"numToStr/Comment.nvim",
		lazy = false,
		config = true,
	},
	{
		"nvim-tree/nvim-web-devicons",
		config = true,
		opts = {
			color_icons = true,
			default = true,
		},
	},
	{
		"akinsho/bufferline.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = true,
		opts = {
			options = {
				separator_style = { "", "" },
				indicator = { style = "none" },
				buffer_close_icon = "",
				diagnostics = false,
				max_name_length = 16,
				tab_size = 16,
			},
			highlights = {
				buffer_selected = { bold = false, italic = false },
				numbers_selected = { bold = false, italic = false },
				diagnostic_selected = { bold = false, italic = false },
				hint_selected = { bold = false, italic = false },
				hint_diagnostic_selected = { bold = false, italic = false },
				info_selected = { bold = false, italic = false },
				info_diagnostic_selected = { bold = false, italic = false },
				warning_selected = { bold = false, italic = false },
				warning_diagnostic_selected = { bold = false, italic = false },
				error_selected = { bold = false, italic = false },
				error_diagnostic_selected = { bold = false, italic = false },
				duplicate_selected = { italic = false },
				duplicate_visible = { italic = false },
				duplicate = { italic = false },
				pick_selected = { bold = false, italic = false },
				pick_visible = { bold = false, italic = false },
				pick = { bold = false, italic = false },
			},
		},
	},
	{
		"nvim-lualine/lualine.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = true,
		opts = {
			options = {
				theme = "auto",
				refresh = { statusline = 1000, tabline = 1000, winbar = 1000 },
				--section_separators = { right = "", left = "" },
				section_separators = { left = "", right = "" },
				component_separators = { left = "", right = "" },
			},
			sections = {
				lualine_a = { "mode" },
				lualine_b = { "filename", "diff" },
				lualine_c = {},
				lualine_x = { { function() return "🐈" end }, "diagnostics" },
				lualine_y = { "branch" },
				lualine_z = {},
			},
		},
	},
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		config = true,
	},
	{
		"nvim-treesitter/nvim-treesitter",
		config = function()
			require("nvim-treesitter.configs").setup({
				ensure_installed = { "lua", "rust", "c" },
				highlight = { enable = true },
			})
		end,
		build = ":TSUpdate"
	},
	{
		"catppuccin/nvim",
		name = "catppuccin",
		priority = 1000
	},
	-- {
	-- 	'AlexvZyl/nordic.nvim',
	-- 	lazy = false,
	-- 	priority = 1000,
	-- 	config = function()
	-- 		require 'nordic'.load()
	-- 	end
	-- },
	{
		"kdheepak/monochrome.nvim",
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
			vim.cmd("colorscheme kanagawa-wave")
			for i, color in ipairs(termcolors) do
				vim.g["terminal_color_" .. i - 1] = color
			end
		end,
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
		config = function()
			require("mason").setup()
			require("mason-lspconfig").setup({
				ensure_installed = { "lua_ls" }
			})
			require 'lspconfig'.cssls.setup {}
			require 'lspconfig'.html.setup {}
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
		"lewis6991/gitsigns.nvim",
		config = true,
	},
	{
		"lukas-reineke/indent-blankline.nvim",
		main = "ibl",
		opts = {
			scope = { enabled = false },
			indent = { char = "│" },
		},
	},
	{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
	{
		"nvim-telescope/telescope.nvim",
		dependencies = { "nvim-lua/plenary.nvim", "nvim-telescope/telescope-fzf-native.nvim" },
		keys = {
			{ "<leader>F", desc = "Find Git Files" },
			{ "<leader>f", desc = "Find All Files" },
			{ "<leader>/", desc = "Find Text" },
			-- { "<leader>b", desc = "Buffers" },
			{ "<leader>s", desc = "Local Symbols" },
			{ "<leader>S", desc = "Global Symbols" },
			{ "<leader>d", desc = "Local Diagnostics" },
			{ "<leader>D", desc = "Global Diagnostics" },
			{ "<leader>q", "<cmd>TodoTelescope<cr>",            desc = "Quickfix Menu" },
			{ "<leader>r", "<cmd>Telescope lsp_references<cr>", desc = "Look for references" }
		},
		config = function()
			require("telescope").setup({
				defaults = {
					layout_config = {
						width = 0.90,
						height = 0.90,
						prompt_position = "bottom", -- TODO: Make prompt and results anchor to the top side
						preview_width = 0.5,
					},
					file_ignore_patterns = {
						".*import",
						".*png"
					},
					layout_strategy = "horizontal",
					wrap_results = true,
				},
			})
			require("telescope").load_extension("fzf")
			local builtin = require("telescope.builtin")
			vim.api.nvim_set_hl(0, "TelescopeBorder", { link = "FloatBorder" })
			vim.keymap.set("n", "<leader>f", builtin.git_files, {})
			vim.keymap.set("n", "<leader>F", builtin.find_files, {})
			vim.keymap.set("n", "<leader>/", builtin.live_grep, {})
			-- vim.keymap.set("n", "<leader>b", function()
			-- 	builtin.buffers({
			-- 		initial_mode = "normal",
			-- 	})
			-- end, {})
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
				-- Constructor = "",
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
	}
})
