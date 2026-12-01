local autocmd = vim.api.nvim_create_autocmd

-- Highlight the yanked portion of text
autocmd("TextYankPost", {
  callback = function()
    vim.highlight.on_yank({ timeout = 200 })
  end,
})
