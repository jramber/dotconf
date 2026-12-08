--[[
    Juan David's minimal config's philosophy
    ========================================

    design goals:
        - single file
        - use native nvim features
        - use default keybindings unless painful otherwise
        - use built-ins unless painful otherwise
        - plugins must be integral to workflow
]]

vim.g.mapleader = " "
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.nu = true
vim.opt.relativenumber = true
vim.opt.foldmethod = "indent"
vim.opt.smartindent = true
vim.opt.autoindent = true
vim.opt.breakindent = true
-- vim.opt.foldmethod = 'indent'
vim.opt.wrap = false
vim.opt.list = true --show trailing characters
vim.opt.listchars = { trail = "@", tab = "> ", space = "·"}
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.hlsearch = false
vim.opt.incsearch = true
vim.opt.scrolloff = 8
vim.opt.colorcolumn = "80,120" -- Should be in accordance with the theme
vim.opt.cursorline = true
vim.opt.mouse="a"
vim.opt.termguicolors = true -- Enable 24bits color
vim.opt.autoread = true --  Auto update the file if changed externally
vim.opt.lazyredraw = true -- faster scroll
-- vim.opt.showmode = false
-- vim.opt.winborder = "single"

vim.pack.add {
    'https://github.com/nvim-lua/plenary.nvim', -- dep
    -- treesitter
    { src = 'https://github.com/nvim-treesitter/nvim-treesitter', version = 'main'},
    -- lsp
    { src = 'https://github.com/neovim/nvim-lspconfig' },
    -- completion
    { src = 'https://github.com/rafamadriz/friendly-snippets' }, -- dependency
    { src = 'https://github.com/L3MON4D3/LuaSnip' },
    { src = 'https://github.com/saghen/blink.cmp' },
    -- 'https://github.com/folke/which-key.nvim',
    { src = 'https://github.com/windwp/nvim-autopairs' },
    -- tmux
    { src ='https://github.com/christoomey/vim-tmux-navigator'},
    -- telescope
    { src = 'https://github.com/nvim-telescope/telescope-fzf-native.nvim', version = 'main' }, -- dependency
    'https://github.com/nvim-telescope/telescope.nvim',
    -- Themes
    -- { src = 'https://github.com/navarasu/onedark.nvim' },
    -- { src = 'https://github.com/folke/tokyonight.nvim' },
    -- { src = 'https://github.com/catppuccin/nvim' },
    { src = 'https://github.com/projekt0n/github-nvim-theme' },
    { src = 'https://github.com/nickkadutskyi/jb.nvim', version = 'main' },
    -- Git
    { src = 'https://github.com/lewis6991/gitsigns.nvim' },
    { src = 'https://github.com/tpope/vim-fugitive' },
    { src = 'https://github.com/kdheepak/lazygit.nvim' },
    -- Docker
    -- 'https://github.com/jesseduffield/lazydocker'
    { src = "https://github.com/kylechui/nvim-surround" },
    -- Zen mode
    { src = 'https://github.com/svampkorg/zenfocus.nvim' },
    { src = 'https://github.com/lukas-reineke/indent-blankline.nvim' },
    { src = 'https://github.com/lukas-reineke/virt-column.nvim' },
    { src = 'https://github.com/SmiteshP/nvim-navic' },
    { src = 'https://github.com/nvim-lualine/lualine.nvim'},
    { src = 'https://github.com/nvim-tree/nvim-web-devicons' },
    { src = 'https://github.com/sindrets/diffview.nvim' },
    { src = 'https://github.com/nvim-telescope/telescope-file-browser.nvim' },
}

--[[
    require'onedark'.setup {
        style = 'darker'
    }
]]

require'diffview'.setup {}

require'focus'.setup {}
require'nvim-autopairs'.setup {}
require'ibl'.setup {
    indent = { char = "▏", tab_char = "▏" },
    -- disables underline
    scope = { char = "▏", show_start = false, show_end = false },
}
require'virt-column'.setup {
  -- Highlight groups from kdtsk/jb.nvim
            highlight = {
                "General_Editor_Guides_VisualGuides",
                "General_Editor_Guides_VisualGuides",
                "General_Editor_Guides_HardWrapGuide",
            },
            char = "▕",
            virtcolumn = "80,100,120",
            exclude = { filetypes = { "netrw" } },
}
require'gitsigns'.setup {
    current_line_blame = true,
}

require'nvim-treesitter'.setup {
    auto_install = true,
    sync_install = false,
    indent = {
        enable = true,
    },
}
require'nvim-treesitter'.install {
    -- web
    'javascript',
    'typescript',
    'tsx',
    'html',
    'css',
    'json',
    -- 
    'markdown',
    'rust',
    'c',
    'cpp',
    'python',
    'lua',
    'luadoc',
    'vim',
    'vimdoc',
}

require'nvim-navic'.setup {
    depth_limit = 4,
    highlight = true,
    color_correction = "dynamic",
    lsp = {
        auto_attach = true,
    },
    format_text = function(text)
        -- This is a workaround for the fact that `nixd` returns
        -- `{anonymous}` as the name of Array kind
        if text == "{anonymous}" then
            return "{a}"
        end
        local len = #text
        local goal_len = 30
        if len <= goal_len then
            return text
        else
            local middle_len = 2 -- Length of ".."
            local left_len = math.floor((goal_len - middle_len) * 0.7)
            local right_len = goal_len - middle_len - left_len
            return text:sub(1, left_len) .. ".." .. text:sub(len - right_len + 1, len)
        end
    end,
}

require'lualine'.setup {
        options = {
            globalstatus = true, -- sets vim.o.laststatus to 3, making the status line global
            component_separators = { left = "", right = "" },
            section_separators = { left = "", right = "" },
            always_divide_middle = true,
        },
        sections = {
            lualine_a = {}, -- Used this for project abbreviation
            lualine_b = {}, -- Used this for project name
            lualine_c = {
                { "nav_bar", padding = { left = 1, right = 0 } },
                {
                    "filetype",
                    padding = { left = 0, right = 0 },
                    icon_only = true,
                    fmt = function(filetype, _)
                        -- forces to use the default filetype icon
                        return filetype ~= "" and filetype or " "
                    end,
                },
                { -- Provides file name
                    "filename",
                    path = 0,
                    padding = { left = 0, right = 0 },
                    file_status = true,
                    newfile_status = true,
                    symbols = { newfile = "[new]", unnamed = "[no name]" },
                    color = function(_)
                        return vim.b.custom_git_status_hl or "StatusLine"
                    end,
                    separator = " ›",
                },
                {
                    function()
                        return require'nvim-navic'.get_location()
                    end,
                    cond = function()
                        return require'nvim-navic'.is_available()
                    end
                },
            },
            lualine_x = {
                {
                    -- Shows currently running linters
                    function()
                        if pack.is_loaded("nvim-lint") then
                            local linters = require("lint").get_running()
                            linters = vim.tbl_map(function(linter)
                                return " " .. linter
                            end, linters)

                            return #linters > 0 and table.concat(linters, " ") or ""
                        end
                        return ""
                    end,
                },
            },
            lualine_y = {
                {
                    "branch",
                    icon = "󰘬",
                    padding = { left = 1, right = 1 },
                },
                { "searchcount", padding = { left = 0, right = 1 } },
                { "location", padding = { left = 0, right = 1 } },
            },
            lualine_z = {
                { "mode" },
            },
        },
        -- No sections in inactive status lines since we
        inactive_sections = {
            lualine_a = {},
            lualine_b = {},
            lualine_c = {},
            lualine_x = {},
            lualine_y = {},
            lualine_z = {},
        },
}

vim.lsp.config('*', {
    capabilities = require('blink.cmp').get_lsp_capabilities(),
    root_markers = { '.git' },
})

vim.lsp.config['luals'] = {
    cmd = { 'lua-language-server' },
    filetypes = { 'lua' },
    root_markers = { { '.luarc.json', '.luarc.jsonc' }, '.git' }, -- Nested lists indicate equal priority, see |vim.lsp.Config|.
    settings = {
      Lua = {
        runtime = {
          version = 'LuaJIT',
        },
        diagnostics = {
            globals = { 'vim', 'require' }
        },
      }
    },
}

vim.lsp.config['biome'] = {
    cmd = function(dispatchers, config)
      local cmd = 'biome'
      local local_cmd = (config or {}).root_dir and config.root_dir .. '/node_modules/.bin/biome'
      if local_cmd and vim.fn.executable(local_cmd) == 1 then
        cmd = local_cmd
      end
      return vim.lsp.rpc.start({ cmd, 'lsp-proxy' }, dispatchers)
    end,
    filetypes = {
      'astro',
      'css',
      'graphql',
      'html',
      'javascript',
      'javascriptreact',
      'json',
      'jsonc',
      'svelte',
      'typescript',
      'typescript.tsx',
      'typescriptreact',
      'vue',
    },
    workspace_required = true,
    root_dir = function(bufnr, on_dir)
      local fname = vim.api.nvim_buf_get_name(bufnr)
      local root_files = { 'biome.json', 'biome.jsonc' }
      root_files = util.insert_package_json(root_files, 'biome', fname)
      local root_dir = vim.fs.dirname(vim.fs.find(root_files, { path = fname, upward = true })[1])
      on_dir(root_dir)
    end,
}
vim.lsp.config['marksman'] = {
    cmd = { "marksman" },
    filetypes = { "markdown", "markdown.mdx" },
    root_makers = { ".marksman.toml", ".git" }
}
vim.lsp.config('ts_ls', {
      init_options = { hostInfo = 'neovim' },
      cmd = { 'typescript-language-server', '--stdio' },
      filetypes = {
        'javascript',
        'javascriptreact',
        'javascript.jsx',
        'typescript',
        'typescriptreact',
        'typescript.tsx',
      },
      root_dir = function(bufnr, on_dir)
        -- The project root is where the LSP can be started from
        -- As stated in the documentation above, this LSP supports monorepos and simple projects.
        -- We select then from the project root, which is identified by the presence of a package
        -- manager lock file.
        local root_markers = { 'package-lock.json', 'yarn.lock', 'pnpm-lock.yaml', 'bun.lockb', 'bun.lock' }
        -- Give the root markers equal priority by wrapping them in a table
        root_markers = vim.fn.has('nvim-0.11.3') == 1 and { root_markers, { '.git' } }
          or vim.list_extend(root_markers, { '.git' })
        -- We fallback to the current working directory if no project root is found
        local project_root = vim.fs.root(bufnr, root_markers) or vim.fn.getcwd()

        on_dir(project_root)
      end,
      handlers = {
        -- handle rename request for certain code actions like extracting functions / types
        ['_typescript.rename'] = function(_, result, ctx)
          local client = assert(vim.lsp.get_client_by_id(ctx.client_id))
          vim.lsp.util.show_document({
            uri = result.textDocument.uri,
            range = {
              start = result.position,
              ['end'] = result.position,
            },
          }, client.offset_encoding)
          vim.lsp.buf.rename()
          return vim.NIL
        end,
      },
      commands = {
        ['editor.action.showReferences'] = function(command, ctx)
          local client = assert(vim.lsp.get_client_by_id(ctx.client_id))
          local file_uri, position, references = unpack(command.arguments)

          local quickfix_items = vim.lsp.util.locations_to_items(references, client.offset_encoding)
          vim.fn.setqflist({}, ' ', {
            title = command.title,
            items = quickfix_items,
            context = {
              command = command,
              bufnr = ctx.bufnr,
            },
          })

          vim.lsp.util.show_document({
            uri = file_uri,
            range = {
              start = position,
              ['end'] = position,
            },
          }, client.offset_encoding)

          vim.cmd('botright copen')
        end,
      },
      on_attach = function(client, bufnr)
        -- ts_ls provides `source.*` code actions that apply to the whole file. These only appear in
        -- `vim.lsp.buf.code_action()` if specified in `context.only`.
        vim.api.nvim_buf_create_user_command(bufnr, 'LspTypescriptSourceAction', function()
          local source_actions = vim.tbl_filter(function(action)
            return vim.startswith(action, 'source.')
          end, client.server_capabilities.codeActionProvider.codeActionKinds)

          vim.lsp.buf.code_action({
            context = {
              only = source_actions,
            },
          })
        end, {})
      end,
})
local function set_python_path(command)
  local path = command.args
  local clients = vim.lsp.get_clients {
    bufnr = vim.api.nvim_get_current_buf(),
    name = 'pyright',
  }
  for _, client in ipairs(clients) do
    if client.settings then
      client.settings.python = vim.tbl_deep_extend('force', client.settings.python, { pythonPath = path })
    else
      client.config.settings = vim.tbl_deep_extend('force', client.config.settings, { python = { pythonPath = path } })
    end
    client:notify('workspace/didChangeConfiguration', { settings = nil })
  end
end

vim.lsp.config('pyright', {
  cmd = { 'pyright-langserver', '--stdio' },
  filetypes = { 'python' },
  root_markers = {
    'pyproject.toml',
    'setup.py',
    'setup.cfg',
    'requirements.txt',
    'Pipfile',
    'pyrightconfig.json',
  },
  settings = {
    python = {
      analysis = {
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
        diagnosticMode = 'openFilesOnly',
      },
    },
  },
  on_attach = function(client, bufnr)
    vim.api.nvim_buf_create_user_command(bufnr, 'LspPyrightOrganizeImports', function()
      local params = {
        command = 'pyright.organizeimports',
        arguments = { vim.uri_from_bufnr(bufnr) },
      }
      client.request('workspace/executeCommand', params, nil, bufnr)
    end, {
      desc = 'Organize Imports',
    })
    vim.api.nvim_buf_create_user_command(bufnr, 'LspPyrightSetPythonPath', set_python_path, {
      desc = 'Reconfigure pyright with the provided python path',
      nargs = 1,
      complete = 'file',
    })
  end,
})
local function reload_workspace(bufnr)
  local clients = vim.lsp.get_clients { bufnr = bufnr, name = 'rust_analyzer' }
  for _, client in ipairs(clients) do
    vim.notify 'Reloading Cargo Workspace'
    ---@diagnostic disable-next-line:param-type-mismatch
    client:request('rust-analyzer/reloadWorkspace', nil, function(err)
      if err then
        error(tostring(err))
      end
      vim.notify 'Cargo workspace reloaded'
    end, 0)
  end
end
local function is_library(fname)
  local user_home = vim.fs.normalize(vim.env.HOME)
  local cargo_home = os.getenv 'CARGO_HOME' or user_home .. '/.cargo'
  local registry = cargo_home .. '/registry/src'
  local git_registry = cargo_home .. '/git/checkouts'

  local rustup_home = os.getenv 'RUSTUP_HOME' or user_home .. '/.rustup'
  local toolchains = rustup_home .. '/toolchains'

  for _, item in ipairs { toolchains, registry, git_registry } do
    if vim.fs.relpath(item, fname) then
      local clients = vim.lsp.get_clients { name = 'rust_analyzer' }
      return #clients > 0 and clients[#clients].config.root_dir or nil
    end
  end
end
vim.lsp.config('rust-analyzer', {
  cmd = { 'rust-analyzer' },
  filetypes = { 'rust' },
  root_dir = function(bufnr, on_dir)
    local fname = vim.api.nvim_buf_get_name(bufnr)
    local reused_dir = is_library(fname)
    if reused_dir then
      on_dir(reused_dir)
      return
    end

    local cargo_crate_dir = vim.fs.root(fname, { 'Cargo.toml' })
    local cargo_workspace_root

    if cargo_crate_dir == nil then
      on_dir(
        vim.fs.root(fname, { 'rust-project.json' })
          or vim.fs.dirname(vim.fs.find('.git', { path = fname, upward = true })[1])
      )
      return
    end

    local cmd = {
      'cargo',
      'metadata',
      '--no-deps',
      '--format-version',
      '1',
      '--manifest-path',
      cargo_crate_dir .. '/Cargo.toml',
    }

    vim.system(cmd, { text = true }, function(output)
      if output.code == 0 then
        if output.stdout then
          local result = vim.json.decode(output.stdout)
          if result['workspace_root'] then
            cargo_workspace_root = vim.fs.normalize(result['workspace_root'])
          end
        end

        on_dir(cargo_workspace_root or cargo_crate_dir)
      else
        vim.schedule(function()
          vim.notify(('[rust_analyzer] cmd failed with code %d: %s\n%s'):format(output.code, cmd, output.stderr))
        end)
      end
    end)
  end,
  capabilities = {
    experimental = {
      serverStatusNotification = true,
    },
  },
  before_init = function(init_params, config)
    -- See https://github.com/rust-lang/rust-analyzer/blob/eb5da56d839ae0a9e9f50774fa3eb78eb0964550/docs/dev/lsp-extensions.md?plain=1#L26
    if config.settings and config.settings['rust-analyzer'] then
      init_params.initializationOptions = config.settings['rust-analyzer']
    end
  end,
  on_attach = function(client, bufnr)
    vim.api.nvim_buf_create_user_command(bufnr, 'LspCargoReload', function()
      reload_workspace(bufnr)
    end, { desc = 'Reload current cargo workspace' })
  end,
})
vim.lsp.enable({'luals', 'ts_ls', 'marksman', 'pyright', 'rust_analyzer'})

require'blink.cmp'.setup {
    snippets = { preset = "luasnip" },
    signature = { enabled = true },
    completion = {
      documentation = { auto_show = true, auto_show_delay_ms = 500 },
      menu = {
        auto_show = true,
        draw = {
          treesitter = { "lsp" },
          columns = { { "kind_icon", "label", "label_description", gap = 1 }, { "kind" } },
        },
        ghost_text = { enabled = true },
      },
    },
    sources = {
      default = {
        "lsp",
        "path",
        "snippets",
        "buffer",
      },
    },
    fuzzy = { implementation = "prefer_rust_with_warning" },
}

local function build_fzf_native()
    local fzf_native_path = vim.fn.stdpath("data") .. "/site/pack/core/opt/telescope-fzf-native.nvim"
    if vim.fn.isdirectory(fzf_native_path) == 1 and vim.fn.filereadable(fzf_native_path .. "/build/libfzf.so") == 0 then
        vim.system({ "make" }, { cwd = fzf_native_path })
    end
end
build_fzf_native()
require'telescope'.setup {
    defaults = {
        border = true,
    },
    build_step = function()
    end,
    pickers = {
        find_files = {
            theme = "ivy",
        },
        colorscheme = {
            enable_preview = true
        }
    },
    extensions = {
        fzf = {},
        file_browser = {
            theme = "ivy",
            hijack_netrw = true,
            dir_icon = "",
        }
    }
}
require'telescope'.load_extension('fzf')
require'telescope'.load_extension('file_browser')

-- This functions is based on TJ's video: https://www.youtube.com/watch?v=xdXE1tOT-qg&list=PLep05UYkc6wTyBe7kPjQFWVXTlhKeQejM
local pickers = require'telescope.pickers'
local finders = require'telescope.finders'
local make_entry = require'telescope.make_entry'
local conf = require'telescope.config'.values
local git_command = require'telescope.utils'.__git_command

local live_multigrep = function(opts)
    opts = opts or {}
    opts.cwd = opts.cwd or vim.uv.cwd()

    local finder = finders.new_async_job {
        command_generator = function(prompt)
            if not prompt or prompt == "" then
                return nil
            end

            local pieces = vim.split(prompt, "  ") -- two spaces
            local args = { "rg" }

            if pieces[1] then
                table.insert(args, "-e")
                table.insert(args, pieces[1])
            end

            if pieces[2] then
                table.insert(args, "-g")
                table.insert(args, pieces[2])
            end

            return vim.tbl_flatten {
                args,
                { "--color=never", "--no-heading", "--with-filename", "--line-number", "--column", "--smart-case" }
            }
        end,
        entry_maker = make_entry.gen_from_vimgrep(opts),
        cwd = opts.cwd,
    }

    pickers.new(opts, {
        debounce = 100,
        prompt_title = "Multi Grep",
        finder = finder,
        previewer = conf.grep_previewer(opts),
        sorter = require("telescope.sorters").empty(),
    }):find()
end

-- LspAttach keymaps
vim.api.nvim_create_autocmd(
  "LspAttach",
  { --  Use LspAttach autocommand to only map the following keys after the language server attaches to the current buffer
    group = vim.api.nvim_create_augroup("UserLspConfig", {}),
    callback = function(ev)
      vim.bo[ev.buf].omnifunc = "v:lua.vim.lsp.omnifunc" -- Enable completion triggered by <c-x><c-o>

      local opts = { buffer = ev.buf }
      vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
      vim.keymap.set("n", "<leader><space>", vim.lsp.buf.hover, opts)
      vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
      vim.keymap.set("n", "<leader>D", vim.lsp.buf.type_definition, opts)
      vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
      vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)

      -- vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts)
      vim.keymap.set("n", "<leader>f", vim.lsp.buf.format)

      vim.keymap.set("n", "<leader>d", function()
        vim.diagnostic.open_float({
          border = "rounded",
        })
      end, opts)
    end,
  }
)

local map = vim.keymap.set
map('n', '<leader>ff', require'telescope.builtin'.find_files, { desc = 'Telescope find files' })
map("n", "<leader>fg", function() live_multigrep(require'telescope.themes') end)
map({ 'n', 'v' }, "<leader>tg", require'telescope.builtin'.grep_string)
-- quickfix and location list naviagtion
map("n", "<C-k>", "<cmd>cnext<CR>zz")
map("n", "<C-j>", "<cmd>cprev<CR>zz")
map("n", "<leader>k", "<cmd>lnext<CR>zz")
map("n", "<leader>j", "<cmd>lprev<CR>zz")
-- Source nvim config changes
map("n", "<leader>so", ":update<CR> :source<CR>")
-- Save and quit current file quicker
map("n", "<leader>w", ":w<cr>", { silent = false, noremap = true })
map({ "n", "t" }, "<leader>q", ":q<cr>", { silent = false, noremap = true })
-- Yank to system clipboard
map("n", "<leader>y", '"+y')
map("v", "<leader>y", '"+y')
map("n", "<leader>Y", '"+Y')
-- Open buffer to the right
map("n", "<leader>v", ":vsplit<CR>")
map("n", "<leader>h", ":split<CR>")
-- Move selection up and down
map("v", "<C-Down>", ":m '>+1<CR>gv=gv")
map("v", "<C-Up>", ":m '<-2<CR>gv=gv")
-- Document symbols to quickfix
map('n', '<leader>ds', '<cmd>:lua vim.lsp.buf.document_symbol({ loclist = false })<CR>', { noremap = true, silent = true })
map('n', '<leader>dia', '<cmd>:lua vim.diagnostic.setqflist({ buffer = 0 })<CR>', { noremap = true, silent = true })
-- map('n', '<leader>td', require'telescope.builtin.diagnostics', { desc = 'Telescope diagnostics' })
-- Zen mode
map('n', '<leader>Zf', ':Focus<CR>')
map('v', '<leader>Zn', ":'<,'>Narrow<CR>")
-- Telescope file browser
-- map('n', '<leader>fb', function() require'telescope'.extensions.file_browser.file_browser({ hidden = true }) end)
map('n', '<leader>fb', ':Telescope file_browser path=%:p:h select_buffer=true<CR>')

vim.cmd("set completeopt+=noselect")

-- Change the color of the folds
vim.cmd("highlight Folded guifg=#b7c1e3 guibg=#2D3047")
local ok, _ = pcall(vim.cmd, 'colorscheme jb')
if not ok then
  vim.cmd 'colorscheme default'
end

-- vim.api.nvim_create_autocmd("LspAttach", {
-- 	callback = function(ev)
-- 		local client = vim.lsp.get_client_by_id(ev.data.client_id)
-- 		if client ~= nil and client:supports_method("textDocument/completion") then
-- 			vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
-- 		end
-- 	end,
-- })

-- Highlight yank
vim.api.nvim_create_autocmd("textyankpost", {
  group = vim.api.nvim_create_augroup("highlight_yank", { clear = true }),
  pattern = "*",
  desc = "highlight selection on yank",
  callback = function()
    vim.highlight.on_yank({ timeout = 200, visual = true })
  end,
})
-- no auto continue comments on new line
vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("no_auto_comment", {}),
	callback = function()
		vim.opt_local.formatoptions:remove({ "c", "r", "o" })
	end,
})
-- ide like highlight when stopping cursor
vim.api.nvim_create_autocmd("CursorMoved", {
	group = vim.api.nvim_create_augroup("LspReferenceHighlight", { clear = true }),
	desc = "Highlight references under cursor",
	callback = function()
		-- Only run if the cursor is not in insert mode
		if vim.fn.mode() ~= "i" then
			local clients = vim.lsp.get_clients({ bufnr = 0 })
			local supports_highlight = false
			for _, client in ipairs(clients) do
				if client.server_capabilities.documentHighlightProvider then
					supports_highlight = true
					break -- Found a supporting client, no need to check others
				end
			end

			if supports_highlight then
				vim.lsp.buf.clear_references()
				vim.lsp.buf.document_highlight()
			end
		end
	end,
})
-- ide like highlight when stopping cursor
vim.api.nvim_create_autocmd("CursorMovedI", {
	group = "LspReferenceHighlight",
	desc = "Clear highlights when entering insert mode",
	callback = function()
		vim.lsp.buf.clear_references()
	end,
})

