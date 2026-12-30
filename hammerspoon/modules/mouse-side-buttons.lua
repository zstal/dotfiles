--
-- Mouse side buttons as trackpad swipes
--

local M = {}

local mouseBackButton = 3
local mouseForwardButton = 4

local function postSwipe(direction)
  hs.eventtap.event.newGesture('beginSwipe' .. direction):post()
  hs.eventtap.event.newGesture('endSwipe' .. direction):post()
end

M.tap = hs.eventtap.new({ hs.eventtap.event.types.otherMouseDown }, function(event)
  local button = event:getProperty(hs.eventtap.event.properties.mouseEventButtonNumber)
  if button == mouseBackButton then
    postSwipe('Left')
    return true
  elseif button == mouseForwardButton then
    postSwipe('Right')
    return true
  end
  return false
end)
M.tap:start()

return M
