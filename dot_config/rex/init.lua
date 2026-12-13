-- Migrated from tmux (~/.config/tmux/tmux.conf) and Herdr (~/.config/herdr/config.toml).
-- Prefix ctrl+s starts every sequence below.

-- Pass the prefix through to programs that use it themselves.
rex.bind("ctrl+s>ctrl+s", "pane.send_key", { key = "ctrl+s" })

-- tmux
rex.bind("ctrl+s>shift+'", "pane.split", { direction = "down" })
rex.bind("ctrl+s>shift+5", "pane.split", { direction = "right" })
rex.bind("ctrl+s>c", "client.tab.new")
rex.bind("ctrl+s>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+s>v", "pane.split", { direction = "right" })
rex.bind("ctrl+s>\\", "pane.split", { direction = "right" })
rex.bind("ctrl+s>-", "pane.split", { direction = "down" })
rex.bind("ctrl+s>shift+-", "pane.split", { direction = "down" })
rex.bind("ctrl+s>x", "pane.close")

-- tmux's default window keys, which the migration skipped because
-- tmux.conf never spelled them out.
rex.bind("ctrl+s>n", "client.tab.next")
rex.bind("ctrl+s>p", "client.tab.previous")
for tab_index = 1, 9 do
  rex.bind("ctrl+s>" .. tab_index, "client.tab.goto", { index = tab_index })
end

-- Herdr
rex.bind("ctrl+s>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+alt+h", "pane.focus", { direction = "left" })
rex.bind("ctrl+s>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+alt+j", "pane.focus", { direction = "down" })
rex.bind("ctrl+s>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+alt+k", "pane.focus", { direction = "up" })
rex.bind("ctrl+s>l", "pane.focus", { direction = "right" })
rex.bind("ctrl+alt+l", "pane.focus", { direction = "right" })

-- Leaderless ctrl+hjkl, as vim-tmux-navigator does in tmux: programs that use
-- these keys themselves keep them, every other pane moves focus.
-- Nvim hands off at its own split edge in ~/.config/nvim/lua/plugins/tmux.lua.
local terminal = "com.superlogical.terminal"
local passthrough_programs = { nvim = true, vim = true, vi = true, view = true, fzf = true }

local function foreground_program()
  local process = rex.block.call(terminal, "process", {})
  local foreground = process and process.foreground
  return foreground and foreground.name
end

local function bind_smart_focus(key, direction)
  rex.bind(key, function()
    if passthrough_programs[foreground_program()] then return false end
    rex.session.focus_direction{ direction = direction }
    return true
  end)
end

bind_smart_focus("ctrl+h", "left")
bind_smart_focus("ctrl+j", "down")
bind_smart_focus("ctrl+k", "up")
bind_smart_focus("ctrl+l", "right")
