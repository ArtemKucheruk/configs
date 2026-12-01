local hidden = false
local SK = "/opt/homebrew/bin/sketchybar"

local aerospaceSwitcher = require("aerospace_switcher")
hs.hotkey.bind({"alt"}, "space", aerospaceSwitcher.toggle)

-- Hide sketchybar while the auto-hidden macOS menu bar is revealed (mouse at top of any screen).
-- ponytail: hides the bar on all displays, not just the hovered one
local function setBarHidden(h)
    hidden = h
    hs.task.new(SK, nil, {"--bar", "hidden=" .. (h and "on" or "off")}):start()
end

-- Global, not local: Hammerspoon garbage-collects local watchers and they silently stop.
menuBarWatcher = hs.eventtap.new({hs.eventtap.event.types.mouseMoved}, function()
    local screen = hs.mouse.getCurrentScreen()
    if not screen then return end
    local y = hs.mouse.absolutePosition().y - screen:fullFrame().y
    if y <= 2 and not hidden then
        setBarHidden(true)
    elseif y > 40 and hidden then -- below menu bar (37pt on notch screens) and sketchybar
        setBarHidden(false)
    end
end)
menuBarWatcher:start()
