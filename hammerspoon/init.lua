--
-- init.lua — Hammerspoon configuration file
--

-- Modules are kept alive by package.loaded, so their watchers and taps are not garbage collected
local windowLayout = require('modules.window-layout')
require('modules.caffeine')
require('modules.audio-balance')
require('modules.mouse-side-buttons')
local plainTextClipboard = require('modules.plain-text-clipboard')

--
-- Keybindings
--

local hyper = {'⌃', '⌥', '⌘'}
hs.hotkey.bind(hyper, 'R', hs.reload)
hs.hotkey.bind(hyper, 'H', hs.toggleConsole)
hs.hotkey.bind(hyper, 'K', hs.console.clearConsole)
hs.hotkey.bind(hyper, 'V', plainTextClipboard.toggle)

hs.fnutils.each({
  { key = '`', app = 'Sublime Text' },
  { key = '1', app = 'Ghostty' },
  { key = '2', app = 'Finder' },
  { key = '3', app = 'Fork' },
}, function(item)

local appActivation = function()
  hs.application.launchOrFocus(item.app)

  local app = hs.appfinder.appFromName(item.app)
  if app then
    app:activate()
    app:unhide()
  end
end

hs.hotkey.bind({'⌘', '⇧'}, item.key, appActivation)
end)

windowLayout:bindHotkeys({
  -- bottom_half = { {'⌃', '⌘'}, 'Down' },
  -- max_toggle  = { {'⌃', '⌘'}, 'X' },
  -- top_half    = { {'⌃', '⌘'}, 'Up' },
  center      = { {'⌃', '⌘'}, '2' },
  left_half   = { {'⌃', '⌘'}, '1' },
  right_half  = { {'⌃', '⌘'}, '3' },
})

hs.alert.show('HS config loaded 🎉')
