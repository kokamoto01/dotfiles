-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

vim.api.nvim_create_autocmd("VimEnter", {
  once = true,
  callback = function()
    vim.schedule(function()
      Snacks.explorer.open()
      -- claudecode.nvim が無効な場合は ClaudeCode コマンドが存在しないため、
      -- 存在するときだけ実行して起動時エラーを防ぐ。
      if vim.fn.exists(":ClaudeCode") == 2 then
        vim.cmd("ClaudeCode --continue")
      end
      vim.cmd("wincmd p")
      vim.cmd("stopinsert")
    end)
  end,
})
