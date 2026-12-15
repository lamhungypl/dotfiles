-- Disable the concealing in some file formats
-- The default conceallevel is 3 in LazyVim
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "json", "jsonc", "markdown", "lua" },
	callback = function()
		vim.opt.conceallevel = 0
	end,
})

-- Like Zed `autosave: on_focus_change`: save when leaving a buffer or the app
vim.api.nvim_create_autocmd({ "FocusLost", "BufLeave" }, {
  callback = function(args)
    local bo = vim.bo[args.buf]
    if bo.modified and bo.modifiable and not bo.readonly and bo.buftype == "" and vim.api.nvim_buf_get_name(args.buf) ~= "" then
      vim.api.nvim_buf_call(args.buf, function()
        vim.cmd("silent! update")
      end)
    end
  end,
})

-- Neo-tree: hard lock on sideways scroll. sidescrolloff=0 (plugins/ui.lua) alone misses
-- trackpad/mouse horizontal wheel and re-created Neo-tree buffers, so snap leftcol back to 0.
-- Kept here, not in the neo-tree spec's `init`: that would replace LazyVim's `init`
-- (which opens Neo-tree on `nvim <dir>`).
vim.api.nvim_create_autocmd("WinScrolled", {
  group = vim.api.nvim_create_augroup("neotree_no_hscroll", { clear = true }),
  callback = function()
    for winid in pairs(vim.v.event) do
      local win = tonumber(winid)
      if win and vim.api.nvim_win_is_valid(win) and vim.bo[vim.api.nvim_win_get_buf(win)].filetype == "neo-tree" then
        vim.api.nvim_win_call(win, function()
          if vim.fn.winsaveview().leftcol > 0 then
            vim.fn.winrestview({ leftcol = 0 })
          end
        end)
      end
    end
  end,
})
