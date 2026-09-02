-- Neovim Configuration (init.lua)

-- ============================================================================
-- OPTIONS GÉNÉRALES
-- ============================================================================
vim.opt.background    = 'dark'
vim.opt.autoindent    = true
vim.opt.number        = true
vim.opt.ruler         = true
vim.opt.rulerformat   = '%l-%v'
vim.opt.mouse         = 'a'
vim.opt.showmode      = true
vim.opt.showcmd       = true
vim.opt.encoding      = 'utf-8'
vim.opt.fileencoding  = 'utf-8'
vim.opt.shiftwidth    = 4
vim.opt.tabstop       = 4
vim.opt.hlsearch      = true
vim.opt.list          = true
vim.opt.listchars     = { tab = '· ', trail = '•' }
vim.opt.wildmode      = { 'longest:full', 'full' }
vim.opt.wildmenu      = true
vim.opt.termguicolors = true

-- ============================================================================
-- LAZY.NVIM (package manager)
-- ============================================================================
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({

  -- --------------------------------------------------------------------------
  -- Thème
  -- --------------------------------------------------------------------------
  {
    "morhetz/gruvbox",
    lazy = false,
    priority = 1000,
    config = function()
      vim.g.gruvbox_contrast_dark       = 'hard'
      vim.g.gruvbox_italicize_comments  = 1
      vim.g.gruvbox_improved_strings    = 0
      vim.g.gruvbox_improved_warnings   = 1
      vim.g.gruvbox_transparent_bg      = 1
      vim.cmd("colorscheme gruvbox")
    end,
  },

  { "ryanoasis/vim-devicons" },

  -- --------------------------------------------------------------------------
  -- Linting (ALE)
  -- --------------------------------------------------------------------------
  {
    "dense-analysis/ale",
    config = function()
      vim.g.ale_linters = {
        c   = { 'cc', 'clang', 'norminette' },
        cpp = { 'gpp', 'cppcheck' },
      }
      vim.g.ale_c_norminette_executable = 'norminette'
      vim.g.ale_c_gcc_options           = '-Wall -Wextra -Werror'
      vim.g.ale_linters_explicit        = 1
      vim.g.ale_enabled                 = 1
      vim.g.ale_lint_on_save            = 1
      vim.g.ale_lint_on_text_changed    = 'always'
      vim.g.ale_sign_error              = '✗'
      vim.g.ale_sign_warning            = '⚠'
      vim.g.ale_set_signs               = 1
    end,
  },

  -- --------------------------------------------------------------------------
  -- Tagbar
  -- --------------------------------------------------------------------------
  {
    "preservim/tagbar",
    config = function()
      vim.g.tagbar_compact = 1
    end,
  },

  -- --------------------------------------------------------------------------
  -- Clipboard OSC52
  -- --------------------------------------------------------------------------
  { "ojroques/vim-oscyank" },

  -- --------------------------------------------------------------------------
  -- ASCII art
  -- --------------------------------------------------------------------------
  { "Loufok0/asciii" },

  -- --------------------------------------------------------------------------
  -- 42 Header
  -- --------------------------------------------------------------------------
  {
    "42Paris/42header",
    config = function()
      vim.g.user42 = 'malapoug'
      vim.g.mail42 = 'malapoug@student.42lausanne.ch'
    end,
  },

  -- --------------------------------------------------------------------------
  -- Telescope
  -- --------------------------------------------------------------------------
  {
    "nvim-telescope/telescope.nvim",
	branch = 'master',
    dependencies = { "nvim-lua/plenary.nvim" },
  },

  -- --------------------------------------------------------------------------
  -- WakaTime
  -- --------------------------------------------------------------------------
  { "wakatime/vim-wakatime" },

  -- --------------------------------------------------------------------------
  -- Markdown Preview
  -- --------------------------------------------------------------------------
  {
    "iamcco/markdown-preview.nvim",
    cmd   = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    build = "cd app && yarn install",
    ft    = { "markdown" },
    config = function()
      vim.g.mkdp_auto_start                  = 1
      vim.g.mkdp_auto_close                  = 0
      vim.g.mkdp_refresh_slow                = 0
      vim.g.mkdp_command_for_global          = 0
      vim.g.mkdp_open_to_the_world           = 0
      vim.g.mkdp_open_ip                     = ''
      vim.g.mkdp_browser                     = ''
      vim.g.mkdp_echo_preview_url            = 0
      vim.g.mkdp_browserfunc                 = ''
      vim.g.mkdp_theme                       = 'dark'
      vim.g.mkdp_combine_preview             = 1
      vim.g.mkdp_combine_preview_auto_refresh = 1
      vim.g.mkdp_markdown_css                = ''
      vim.g.mkdp_highlight_css               = ''
      vim.g.mkdp_port                        = ''
      vim.g.mkdp_page_title                  = '「${name}」'
      vim.g.mkdp_filetypes                   = { 'markdown', 'md' }
      vim.g.mkdp_preview_options = {
        mkit = {}, katex = {}, uml = {}, maid = {},
        disable_sync_scroll = 0,
        sync_scroll_type    = 'middle',
        hide_yaml_meta      = 1,
        sequence_diagrams   = {},
        flowchart_diagrams  = {},
        content_editable    = false,
        disable_filename    = 0,
        toc                 = {},
      }
    end,
  },

  -- --------------------------------------------------------------------------
  -- Treesitter
  -- --------------------------------------------------------------------------
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
  },

  -- --------------------------------------------------------------------------
  -- LSP + Mason
  -- --------------------------------------------------------------------------
  {
    "williamboman/mason.nvim",
    config = function()
      require("mason").setup()
    end,
  },
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim", "neovim/nvim-lspconfig" },
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed       = { "clangd" },
        automatic_installation = true,
      })
      -- Nouvelle API nvim 0.11+
      vim.lsp.config('clangd', {
        cmd = { 'clangd' },
        filetypes = { 'c', 'cpp', 'cc', 'h', 'hpp' },
      })
      vim.lsp.enable('clangd')
    end,
  },
  { "neovim/nvim-lspconfig" },

  -- --------------------------------------------------------------------------
  -- Completion (nvim-cmp)
  -- --------------------------------------------------------------------------
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "hrsh7th/cmp-vsnip",
      "hrsh7th/vim-vsnip",
    },
    config = function()
      local cmp = require('cmp')
      cmp.setup({
        snippet = {
          expand = function(args)
            vim.fn["vsnip#anonymous"](args.body)
          end,
        },
        mapping = cmp.mapping.preset.insert({
          ['<Tab>']   = cmp.mapping.select_next_item(),
          ['<S-Tab>'] = cmp.mapping.select_prev_item(),
          ['<CR>']    = cmp.mapping.confirm({ select = true }),
        }),
        sources = {
          { name = 'nvim_lsp' },
          { name = 'buffer' },
          { name = 'path' },
          { name = 'vsnip' },
        },
        formatting = {
          format = function(entry, vim_item)
            local source_names = {
              nvim_lsp = "[LSP]",
              buffer   = "[Buf]",
              path     = "[Path]",
              vsnip    = "[Snip]",
            }
            vim_item.menu = source_names[entry.source.name]
              or ("[" .. entry.source.name .. "]")
            return vim_item
          end,
        },
      })
    end,
  },

  -- --------------------------------------------------------------------------
  -- CodeCompanion
  -- --------------------------------------------------------------------------
  {
    "olimorris/codecompanion.nvim",
    dependencies = { "nvim-lua/plenary.nvim", "nvim-treesitter/nvim-treesitter" },
    config = function()
      require("codecompanion").setup({
        strategies = {
          chat   = { adapter = "ollama" },
          inline = { adapter = "ollama" },
          agent  = { adapter = "ollama" },
        },
        adapters = {
          ollama = function()
            return require("codecompanion.adapters").extend("ollama", {
              schema = {
                model = { default = "dolphin-llama3:latest" },
              },
            })
          end,
        },
      })
    end,
  },

})

-- ============================================================================
-- NETRW
-- ============================================================================
vim.g.netrw_banner       = 0
vim.g.netrw_liststyle    = 3
vim.g.netrw_winsize      = 25
vim.g.netrw_browse_split = 4
vim.g.netrw_syntax_enable = 1
vim.g.netrw_sort_by      = "ext"

-- ============================================================================
-- AUTOCOMMANDES
-- ============================================================================
local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- .tpp → filetype cpp
autocmd({ "BufRead", "BufNewFile" }, {
  pattern  = "*.tpp",
  command  = "set filetype=cpp",
})

-- Netrw colors
augroup("netrw_colors", { clear = true })
autocmd("FileType", {
  group   = "netrw_colors",
  pattern = "netrw",
  callback = function()
    _G.CustomizeNetrwColors()
    vim.opt_local.conceallevel  = 3
    vim.opt_local.concealcursor = 'n'
  end,
})

-- CodeCompanion cleanup ollama
autocmd("BufUnload", {
  pattern = "*codecompanion*",
  command = "silent! !pkill -f '/usr/share/ollama/.ollama/models/blobs'",
})

-- ============================================================================
-- KEYMAPS
-- ============================================================================
local map     = vim.keymap.set
local noremap = { noremap = true, silent = true }

-- Recherche / remplacement visuel
map('v', '<C-r>', '"hy:%s/<C-r>h//gc<left><left><left>', noremap)

-- Touches F
map('n', '<F1>', ':Stdheader<CR>',                                          noremap)
map('n', '<F2>', ':CodeCompanionChat<CR>',                                  noremap)
map('n', '<F3>', function() _G.ToggleRightSplit() end,                      noremap)
map('n', '<F4>', ':below term<CR>',                                         noremap)
map('n', '<F5>', ':below term sh -c "make && ./$(make -s print-name)"<CR>', noremap)
map('n', '<F6>', ':below term python3 %<CR>',                               noremap)
map('n', '<F8>', ':TagbarToggle<CR>',                                       noremap)

-- Navigation fenêtres
map('n', '<TAB>',   '<C-w>w', noremap)
map('n', '<S-TAB>', '<C-w>h', noremap)
map('n', '<SPACE>', ':below term<CR>i', noremap)

-- Splits (pavé numérique)
map('n', '<k6>', ':rightbelow vsplit<CR>', noremap)
map('n', '<k4>', ':vsplit<CR>',            noremap)
map('n', '<k2>', ':split<CR>',             noremap)

-- Commentaire / décommentaire
map('n', '<leader>\\', function() _G.ToggleComment() end,   noremap)
map('i', '<leader>\\', '<Esc>I<Tab>',                        noremap)

-- Point-virgule en fin de ligne
map('n', '<leader>;', function() _G.AddSemicolon() end, noremap)

-- Recherche globale
map('n', '<C-s>', ':%s///g<Left><Left><Left>', noremap)
map('n', '\\j',   ':12,$s/\t/\\t/g<CR>',       noremap)

-- Escape
map('n', '<Esc>', ':<Esc>', noremap)

-- Clipboard OSC52
map('v', '<C-c>', ':OSCYankVisual<CR>', noremap)

-- Taille de police (GUI)
map('n', '+', function() _G.AdjustFontSize(1)  end, noremap)
map('n', '-', function() _G.AdjustFontSize(-1) end, noremap)

-- Telescope
map('n', '<leader>ff', '<cmd>lua require("telescope.builtin").find_files()<cr>', noremap)
map('n', '<leader>fg', '<cmd>lua require("telescope.builtin").live_grep()<cr>',  noremap)
map('n', '<leader>fb', '<cmd>lua require("telescope.builtin").buffers()<cr>',    noremap)
map('n', '<leader>fh', '<cmd>lua require("telescope.builtin").help_tags()<cr>',  noremap)
map('n', '<C-F>',      '<cmd>Telescope live_grep<cr>',                           noremap)

-- Markdown Preview
map('n', '<C-1>', '<Plug>MarkdownPreview',       noremap)
map('n', '<C-2>', '<Plug>MarkdownPreviewStop',   noremap)
map('n', '<C-3>', '<Plug>MarkdownPreviewToggle', noremap)

-- ============================================================================
-- FONCTIONS GLOBALES
-- ============================================================================

-- Ouvre/ferme un split latéral de 20 colonnes (explorateur de fichiers)
_G.ToggleRightSplit = function()
  for w = 1, vim.fn.winnr('$') do
    if vim.fn.getwinvar(w, '&previewwindow') == 0
    and vim.fn.getwinvar(w, '&winfixwidth') == 0 then
      if vim.fn.winwidth(w) == 20 then
        vim.cmd(w .. 'close')
        return
      end
    end
  end
  vim.cmd('vsplit .')
  vim.cmd('vertical resize 20')
end

-- Commente / décommente la ligne courante (style C //)
_G.ToggleComment = function()
  local line = vim.fn.getline('.')
  local newline
  if string.match(line, '^%s*//') then
    -- Décommente : retire // et l'espace éventuel qui suit
    newline = string.gsub(line, '^(%s*)//[%s]?', '%1', 1)
  else
    -- Commente : ajoute // après l'indentation
    newline = string.gsub(line, '^(%s*)', '%1// ', 1)
  end
  vim.fn.setline('.', newline)
end

-- Ajoute un ; en fin de ligne si absent
_G.AddSemicolon = function()
  local line    = vim.fn.getline('.')
  local trimmed = string.match(line, '^(.-)%s*$')
  if trimmed and not string.match(trimmed, ';$') then
    vim.fn.setline('.', line .. ';')
  end
end

-- Ajuste la taille de police dans les interfaces graphiques (ex: Neovide)
_G.AdjustFontSize = function(delta)
  local fonts = vim.opt.guifont:get()
  if not fonts or #fonts == 0 or fonts[1] == '' then return end
  local parts = vim.split(fonts[1], ':h')
  if #parts < 2 then return end
  local size = math.max(6, math.min(100, (tonumber(parts[2]) or 12) + delta))
  vim.opt.guifont = parts[1] .. ':h' .. size
end

-- Coloration syntaxique personnalisée dans Netrw
_G.CustomizeNetrwColors = function()
  vim.cmd('syntax clear')
  local types = {
    { pat = [[^\v.*\.c$]],                         name = 'NetrwCFile',    cterm = 5,          gui = 'magenta'  },
    { pat = [[^\v.*\.cpp$]],                        name = 'NetrwCppFile',  cterm = 5,          gui = 'magenta'  },
    { pat = [[^\v.*\.cc$]],                         name = 'NetrwCcFile',   cterm = 5,          gui = 'magenta'  },
    { pat = [[^\v.*\.h$]],                          name = 'NetrwHFile',    cterm = 36,         gui = 'cyan'     },
    { pat = [[^\v.*\.hpp$]],                        name = 'NetrwHppFile',  cterm = 36,         gui = 'cyan'     },
    { pat = [[^\v.*\.o$]],                          name = 'NetrwOFile',    cterm = 8,          gui = '#928374'  },
    { pat = [[^\v(^|/)([mM]akefile|.*\.mak)$]],    name = 'NetrwMakefile', cterm = 'DarkBlue', gui = '#fb4934'  },
  }
  for _, t in ipairs(types) do
    vim.cmd(string.format('syntax match %s "%s"', t.name, t.pat))
    if type(t.cterm) == 'number' then
      vim.cmd(string.format('highlight %s ctermfg=%d guifg=%s', t.name, t.cterm, t.gui))
    else
      vim.cmd(string.format('highlight %s ctermfg=%s guifg=%s', t.name, t.cterm, t.gui))
    end
  end
  -- Dossiers / liens / labels C
  vim.cmd('highlight NetrwDir    ctermfg=LightBlue guifg=#83a598')
  vim.cmd('highlight NetrwLink   ctermfg=Blue      guifg=#fabd2f')
  vim.cmd('highlight NetrwCLabel ctermfg=Red       guifg=#fabd2f')
end
