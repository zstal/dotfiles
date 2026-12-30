--
-- Audio balance fix
--

local M = {}

local wantedBalance = 0.5
local epsilon = 1e-10

local function isEqual(a, b)
  return math.abs(a - b) <= epsilon
end

function M.fix()
  local device = hs.audiodevice.defaultOutputDevice()
  if not device then print('[fixAudioBalance] device not available'); return end
  local actualBalance = device:balance()
  if not actualBalance then print('[fixAudioBalance] balance not available'); return end
  if not isEqual(actualBalance, wantedBalance) then
    device:setBalance(wantedBalance)
    hs.alert('Audio balance fixed 🎧✅', 1)
  end
end

hs.audiodevice.watcher.setCallback(function(event)
  if event == 'dev#' or event == 'dOut' then
    M.fix()
  end
end)
hs.audiodevice.watcher.start()

return M
