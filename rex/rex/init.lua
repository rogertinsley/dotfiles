local prefix = "ctrl+s"

require("plugins.rexessions").setup({ key = prefix .. ">f" })

-- Match the split, reload, and copy-mode shortcuts used in tmux.
rex.bind(prefix .. ">h", "pane.split", { direction = "right" })
rex.bind(prefix .. ">v", "pane.split", { direction = "down" })
rex.bind(prefix .. ">r", "client.config.reload")
rex.bind(prefix .. ">[", "pane.copy_mode.enter")

for index = 1, 9 do
  rex.bind("alt+[Digit" .. index .. "]", "client.tab.goto", { index = index })
end

-- Press the prefix twice to send Ctrl+S to the focused terminal.
rex.bind(prefix .. ">" .. prefix, "pane.send_key", { key = prefix })
