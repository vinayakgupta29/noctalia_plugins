--!strict
local currentIm = "keyboard-us"

local function renderWidget()
  barWidget.setGlyph("language")
  barWidget.setTooltip("Input Method", string.format("Current: %s", currentIm))
end

function update()
  currentIm = noctalia.state.get("current_im") or currentIm
  renderWidget()
end

function onClick()
  noctalia.togglePanel("vinayakgupta29/inputmethod:panel")
end

function onRightClick()
  noctalia.togglePanel("vinayakgupta29/inputmethod:panel")
end

noctalia.state.watch("current_im", function(newIm)
  if newIm and typeof(newIm) == "string" then
    currentIm = newIm
    renderWidget()
  end
end)

renderWidget()
