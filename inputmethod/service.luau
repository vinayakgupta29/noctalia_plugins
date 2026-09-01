--!strict
local DEFAULT_IMS = {
  "keyboard-us",
  "m17n_hi_itrans",
  "m17n_sa_itrans",
  "mozc",
  "m17n_hi_vedmata",
  "m17n_hi_inscript2",
}

local function trim(s: string): string
  return (string.gsub(s, "^%s*(.-)%s*$", "%1"))
end

local function fetchAvailableIms()
  local profileCmd = "awk -F= 'BEGIN { IGNORECASE=1 } /^Name=/ && $0 !~ /Default/ { print $2 }' \"$HOME/.config/fcitx5/profile\""
  noctalia.runAsync(profileCmd, function(result)
    if result.exitCode == 0 and #result.stdout > 0 then
      local ims = {}
      for line in string.gmatch(result.stdout, "[^\r\n]+") do
        local trimmed = trim(line)
        if #trimmed > 0 then
          table.insert(ims, trimmed)
        end
      end
      if #ims > 0 then
        noctalia.state.set("ims", ims)
        return
      end
    end
    -- Fallback to default list if profile is unreadable or empty
    if not noctalia.state.get("ims") then
      noctalia.state.set("ims", DEFAULT_IMS)
    end
  end)
end

local function fetchCurrentIm()
  noctalia.runAsync("/usr/bin/fcitx5-remote -n", function(result)
    if result.exitCode == 0 then
      local current = trim(result.stdout)
      if #current > 0 then
        noctalia.state.set("current_im", current)
      end
    end
  end)
end

function update()
  local pollInterval = noctalia.getConfig("poll_interval_ms") or 1000
  noctalia.setUpdateInterval(pollInterval)
  fetchCurrentIm()
end

function onIpc(event: string, payload: string)
  if event == "switch_im" and #payload > 0 then
    local target = payload
    local switchCmd = string.format(
      "/usr/bin/fcitx5-remote -o >/dev/null 2>&1 && /usr/bin/fcitx5-remote -s %q",
      target
    )
    noctalia.runAsync(switchCmd, function(result)
      if result.exitCode == 0 then
        noctalia.state.set("current_im", target)
      end
      fetchCurrentIm()
    end)
  elseif event == "refresh" then
    fetchAvailableIms()
    fetchCurrentIm()
  end
end

function onConfigChanged()
  fetchCurrentIm()
end

-- Initialize state on load
noctalia.state.set("current_im", "keyboard-us")
noctalia.state.set("ims", DEFAULT_IMS)
fetchAvailableIms()
fetchCurrentIm()
