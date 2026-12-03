-- Mirrors herdr's keys (~/.config/herdr/config.toml): prefix alt+space, tmux-style.
-- herdr workspace = rex session, tab = tab, pane = pane.
local P = "alt+space>"
local function bind(k, action, args) rex.bind(P .. k, action, args) end

bind("alt+space", "pane.send_key", { key = "alt+space" })

-- workspaces -> sessions
bind("shift+n", "session.new")
bind("shift+w", "session.rename")
bind("shift+d", "session.close")
bind("w", "session.switch")
bind("g", "pane.go_to")

-- tabs
bind("c", "client.tab.new")
bind("n", "client.tab.next")
bind("p", "client.tab.previous")
bind("shift+t", "client.tab.rename")
bind("shift+x", "client.tab.close")
for i = 1, 9 do bind(tostring(i), "client.tab.goto", { index = i }) end

-- panes
bind("v", "pane.split", { direction = "right" })
bind("-", "pane.split", { direction = "down" })
bind("x", "pane.close")
bind("z", "pane.zoom")
bind("shift+p", "pane.rename")
bind("[", "pane.copy_mode.enter")
bind("tab", "pane.focus_next")
bind("shift+tab", "pane.focus_previous")
for key, dir in pairs({ h = "left", j = "down", l = "right" }) do
  bind(key, "pane.focus", { direction = dir })
  bind("shift+" .. key, "pane.move", { direction = dir })
end
bind("shift+k", "pane.move", { direction = "up" })
-- ponytail: herdr has prefix+k = command bar (overrides focus up), so same here
bind("k", "client.palette.toggle")
bind("alt+i", "pane.new_floating")

-- misc
bind("b", "client.sidebar.toggle")
bind("s", "client.settings")
bind("shift+/", "client.palette.toggle")
bind("shift+r", "client.config.reload")

-- resize mode (herdr prefix+r)
bind("r", "client.mode.enter", { name = "resize" })
rex.mode("resize", { exclusive = true })
for key, dir in pairs({ h = "left", j = "down", k = "up", l = "right",
                        left = "left", down = "down", up = "up", right = "right" }) do
  rex.bind("resize/" .. key, "pane.resize", { direction = dir })
  rex.bind("resize/shift+" .. key, "pane.resize", { direction = dir, amount = 15 })
end
rex.bind("resize/=", "pane.balance")
rex.bind("resize/enter", "client.mode.exit")
rex.bind("resize/q", "client.mode.exit")
