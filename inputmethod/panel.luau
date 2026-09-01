--!strict
local DEFAULT_IMS = {
  "keyboard-us",
  "m17n_hi_itrans",
  "m17n_sa_itrans",
  "mozc",
  "m17n_hi_vedmata",
  "m17n_hi_inscript2",
}

local currentIm = "keyboard-us"
local imList = DEFAULT_IMS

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
  local list = (#imList > 0) and imList or DEFAULT_IMS
  local count = #list
  local rows = {}

  for i = 1, count, 2 do
    local im1 = list[i]
    local im2 = list[i + 1]

    local rowButtons = {}
    if im1 then
      table.insert(rowButtons, ui.button({
        key = im1,
        text = string.upper(im1),
        fontSize = 12,
        contentAlign = "center",
        width = 175,
        height = 38,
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
        fontSize = 12,
        contentAlign = "center",
        width = 175,
        height = 38,
        variant = (im2 == currentIm) and "primary" or "default",
        selected = (im2 == currentIm),
        onClick = function()
          switchIm(im2)
        end,
      }))
    else
      -- Maintain exact 2-column symmetry if count is odd
      table.insert(rowButtons, ui.box({
        width = 175,
        height = 38,
        fill = "transparent",
      }))
    end

    table.insert(rows, ui.row({
      gap = 8,
      fill = true,
      justify = "space_between",
      align = "center",
    }, rowButtons))
  end

  panel.render(ui.scroll({
    padding = 12,
    gap = 8,
    fill = true,
  }, rows))
end

function onOpen()
  currentIm = noctalia.state.get("current_im") or currentIm
  local stateIms = noctalia.state.get("ims")
  if stateIms and typeof(stateIms) == "table" and #stateIms > 0 then
    imList = stateIms
  else
    imList = DEFAULT_IMS
  end
  renderPanel()
end

noctalia.state.watch("current_im", function(val)
  if val and typeof(val) == "string" then
    currentIm = val
    renderPanel()
  end
end)

noctalia.state.watch("ims", function(val)
  if val and typeof(val) == "table" and #val > 0 then
    imList = val
    renderPanel()
  end
end)
