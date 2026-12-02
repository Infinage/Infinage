local FzfLua = require('fzf-lua')

-- config
FzfLua.setup({
  { 'cli' },
  keymap = {
      fzf = {
        ["Alt-j"] = "preview-down",
        ["Alt-k"] = "preview-up",
        ["Alt-n"] = "preview-half-page-down",
        ["Alt-m"] = "preview-half-page-up",
        ["ctrl-l"] = "forward-char",
        ["ctrl-h"] = "backward-char",
        ["ctrl-backspace"] = "backward-kill-word",
      },
      builtin = {
        ["Alt-j"] = "preview-down",
        ["Alt-k"] = "preview-up",
        ["Alt-n"] = "preview-half-page-down",
        ["Alt-m"] = "preview-half-page-up",
        ["ctrl-l"] = "forward-char",
        ["ctrl-h"] = "backward-char",
        ["ctrl-backspace"] = "backward-kill-word",
      },
  }
})
