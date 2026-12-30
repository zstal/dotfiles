--
-- WindowHalfsAndThirds with a padded center layout
--

hs.loadSpoon('WindowHalfsAndThirds')

local centerPaddingRatioX = 0.10
local centerPaddingRatioY = 0.05

local function centerWithPadding()
  local win = hs.window.focusedWindow()
  if not win then return end
  local screen = win:screen():frame()
  local paddingX = screen.w * centerPaddingRatioX
  local paddingY = screen.h * centerPaddingRatioY
  win:setFrame({
    x = screen.x + paddingX,
    y = screen.y + paddingY,
    w = screen.w - paddingX * 2,
    h = screen.h - paddingY * 2,
  })
end

spoon.WindowHalfsAndThirds.center = centerWithPadding

return spoon.WindowHalfsAndThirds
