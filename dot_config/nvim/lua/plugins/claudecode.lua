return {
  "coder/claudecode.nvim",
  enabled = false,
  dependencies = { "folke/snacks.nvim" },
  event = "VimEnter",
  opts = {
    diff_opts = {
      open_in_new_tab = true,
    },
    -- split_side はデフォルト("right")に戻す。左側分割にすると画面下半分が
    -- 別ウィンドウに占有される問題が起きたため。
    terminal = {
      split_width_percentage = 0.50, -- Claude ウィンドウを画面幅の50%にする
    },
  },
  keys = {
    { "<leader>a", nil, desc = "AI/Claude" },
    { "<leader>ac", "<cmd>ClaudeCode<cr>", desc = "Toggle Claude" },
    { "<leader>af", "<cmd>ClaudeCodeFocus<cr>", desc = "Focus Claude" },
    { "<leader>as", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Send to Claude" },
    { "<leader>ar", "<cmd>ClaudeCode --resume<cr>", desc = "Resume Claude session" },
    { "<leader>aC", "<cmd>ClaudeCode --continue<cr>", desc = "Continue last Claude session" },
  },
}
