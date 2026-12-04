-- An `agent exec` unit (the harness's exec/*.md) may start with a
-- `#!/usr/bin/env -S agent exec` line before its `---` front matter.
-- Treesitter's markdown parser only recognizes front matter on line 1, so
-- such a file parses as setext headings and lists. Open it as YAML instead:
-- the front matter is most of the file.
vim.filetype.add({
  pattern = {
    ['.*%.md'] = {
      function(_, bufnr)
        local l = vim.api.nvim_buf_get_lines(bufnr, 0, 2, false)
        if (l[1] or ''):match('^#!.*agent exec') and l[2] == '---' then
          return 'yaml'
        end
      end,
      { priority = 10 },
    },
  },
})
