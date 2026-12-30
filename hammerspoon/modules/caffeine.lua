--
-- Caffeine
--

local M = {}

M.menubar = hs.menubar.new()

local function updateDisplay(state)
  if state then
    M.menubar:setIcon('Spoons/Caffeine.spoon/caffeine-on.pdf')
    hs.alert('☕️✅', 1)
  else
    M.menubar:setIcon('Spoons/Caffeine.spoon/caffeine-off.pdf')
    hs.alert('☕️❌', 1)
  end
end

function M.toggle()
  updateDisplay(hs.caffeinate.toggle('displayIdle'))
end

function M.remove()
  M.menubar:delete()
  M.menubar = nil
end

if M.menubar then
  M.menubar:setClickCallback(M.toggle)
  updateDisplay(hs.caffeinate.get('displayIdle'))
end

return M
