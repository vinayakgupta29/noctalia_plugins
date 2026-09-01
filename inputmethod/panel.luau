--!strict
local currentIm = "keyboard-us"
local imList = {}

local function switchIm(imName: string)
  currentIm = imName
  local switchCmd = string.format(
    "/usr/bin/fcitx5-remote -o >/dev/null 2>&1 && /usr/bin/fcitx5-remote -s %q",
    imName
  )
  noctalia.runAsync(switchCmd, function()
    noctalia.state.set("current_im", imName)
  end)
  panel.close()
end

local function renderPanel()
  local rows = {}
  local count = #imList

  for i = 1, count, 2 do
    local im1 = imList[i]
    local im2 = imList[i + 1]

    local rowButtons = {}
    if im1 then
      table.insert(rowButtons, ui.button({
        key = im1,
        text = string.upper(im1),
        flexGrow = 1,
        controlSize = "md",
        variant = (im1 == currentIm) and "primary" or "default",
        selected = (im1 == currentIm),
        onClick = function()
          switchIm(im1)
        end,
      }))
    end

    if im2 then
      table.insert(rowButtons, ui.button({
        key = im2,
        text = string.upper(im2),
        flexGrow = 1,
        controlSize = "md",
        variant = (im2 == currentIm) and "primary" or "default",
        selected = (im2 == currentIm),
        onClick = function()
          switchIm(im2)
        end,
      }))
    end

    table.insert(rows, ui.row({
      gap = 6,
      fill = true,
    }, rowButtons))
  end

  panel.render(ui.scroll({
    padding = 8,
    gap = 6,
  }, rows))
end

function onOpen()
  currentIm = noctalia.state.get("current_im") or currentIm
  imList = noctalia.state.get("ims") or imList
  renderPanel()
end

noctalia.state.watch("current_im", function(val)
  if val and typeof(val) == "string" then
    currentIm = val
    renderPanel()
  end
end)

noctalia.state.watch("ims", function(val)
  if val and typeof(val) == "table" then
    imList = val
    renderPanel()
  end
end)
