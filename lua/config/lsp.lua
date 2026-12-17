local telescope_builtin = require('telescope.builtin')

require('mason').setup()

vim.lsp.config('lua_ls', {
   settings = {
      Lua = {
         diagnostics = { globals = { 'vim' } },
         workspace = { checkThirdParty = false },
      },
   },
})

vim.lsp.config('clangd', {
   cmd = { 'clangd', '--header-insertion=never' },
})

vim.lsp.config('basedpyright', {
   settings = {
      basedpyright = {
         analysis = { typeCheckingMode = 'standard' },
      },
   },
})

vim.lsp.config('neocmake', {
   cmd_cwd = vim.fn.stdpath('cache'),
   init_options = {
      buildDirectory = vim.fn.stdpath('cache') .. '/neocmake-build',
   },
})

-- i like autopep8

local function format(buf, async)
   if vim.bo[buf].filetype ~= 'python' then
      return vim.lsp.buf.format({ bufnr = buf, async = async, timeout_ms = 10000 })
   end
   local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
   local res = vim.system({ 'autopep8', '--max-line-length', '120', '-' },
      { stdin = table.concat(lines, '\n') .. '\n', text = true }):wait()
   if res.code ~= 0 then return vim.notify('autopep8: ' .. res.stderr, vim.log.levels.WARN) end
   local new = vim.split((res.stdout:gsub('\r', ''):gsub('\n$', '')), '\n')
   if vim.deep_equal(lines, new) then return end
   local view = vim.fn.winsaveview()
   vim.api.nvim_buf_set_lines(buf, 0, -1, false, new)
   vim.fn.winrestview(view)
end

vim.lsp.config('html', {
   settings = {
      html = {
         format = {
            tabSize = 3,
            insertSpaces = true,
         },
      },
   },
})

vim.lsp.config('*', {
   capabilities = {
      workspace = {
         didChangeWatchedFiles = { dynamicRegistration = false },
      },
   },
})

require('mason-lspconfig').setup({
   ensure_installed = { 'lua_ls', 'basedpyright', 'clangd', 'neocmake', 'glsl_analyzer', 'jsonls', 'html' },
   automatic_enable = true,
})

vim.diagnostic.config({
   virtual_text = { current_line = true },
   severity_sort = true,
})

vim.api.nvim_create_autocmd('LspAttach', {
   callback = function(args)
      local map = function(mode, lhs, rhs, desc)
         vim.keymap.set(mode, lhs, rhs, { buffer = args.buf, desc = desc })
      end

      map('n', 'gd', vim.lsp.buf.definition, 'Goto definition')
      map('n', 'grd', vim.lsp.buf.definition, 'Goto definition')
      map('n', 'grD', vim.lsp.buf.declaration, 'Goto declaration')
      map('n', 'gri', telescope_builtin.lsp_implementations, 'Goto implementation')
      map('n', 'grr', telescope_builtin.lsp_references, 'References')
      map('n', 'K', vim.lsp.buf.hover, 'Hover docs')

      map('n', '<leader>cgd', vim.lsp.buf.definition, 'goto definition')
      map('n', '<leader>cgD', vim.lsp.buf.declaration, 'goto declaration')
      map('n', '<leader>cgi', telescope_builtin.lsp_implementations, 'goto implementation')
      map('n', '<leader>cgr', telescope_builtin.lsp_references, 'references')
      map('n', '<leader>ck', vim.lsp.buf.hover, 'hover docs')

      map('n', '<leader>cr', vim.lsp.buf.rename, 'rename symbol')
      map({ 'n', 'x' }, '<leader>ca', vim.lsp.buf.code_action, 'code action')
      map('n', '<leader>cf', function() format(args.buf, true) end, 'format buffer')

      vim.api.nvim_create_autocmd('BufWritePre', {
         buffer = args.buf,
         group = vim.api.nvim_create_augroup('lsp_format_' .. args.buf, { clear = true }),
         callback = function()
            if vim.bo[args.buf].filetype == 'python' or #vim.lsp.get_clients({ bufnr = args.buf, method = 'textDocument/formatting' }) > 0 then
               format(args.buf, false)
            end
         end,
      })

      map('n', '[d', function() vim.diagnostic.jump({ count = -1, float = true }) end, 'Prev diagnostic')
      map('n', ']d', function() vim.diagnostic.jump({ count = 1, float = true }) end, 'Next diagnostic')
      map('n', '<leader>cd', vim.diagnostic.open_float, 'line diagnostics')
   end,
})
