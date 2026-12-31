-- https://wiki.hypr.land/configuring/

hl.on("hyprland.start", function ()
  hl.exec_cmd("bash /home/colin/.dotfiles/wsbashrc")
end)

-- hl.env("NAME", "val")

hl.config({
  general = {
    gaps_in = 10,
    gaps_out = 20,

    border_size = 1,

    col = {
      active_border   = "rgba(33ccffee)",
      inactive_border = "rgba(595959aa)",
    },

    layout = "master",
  },

  master = {
    new_status = "master",
  },

  input = {
    kb_layout  = "us",
    kb_options = "caps:escape",
    follow_mouse = 1,
    sensitivity = -0.93,
    natural_scroll = true,
    touchpad = {
      natural_scroll = true,
    },
  },

  misc = {
    bell_sound = "none",
    disable_autoreload = true,
  },

  ecosystem = {
    enforce_permissions = true,
  },

  animations = {
    enabled = false
  },
})

local function set_floating(action)
  toggle = toggle or "set"
  local win = hl.get_active_window()
  if win.floating == true then
    if action == "toggle" then
      hl.dispatch(hl.dsp.window.float({ action = "unset" }))
    end
    return
  end
  size = win.size
  hl.dispatch(hl.dsp.window.float())
  hl.dispatch(hl.dsp.window.resize(size))
end

local function update_tags_cache()
  local file = io.open("/home/colin/.cache/hyprtags.txt", "w")

  local tags = hl.get_workspaces()
  local current = hl.get_active_special_workspace() or hl.get_active_workspace()

  local tagnames = { "1 ", "2 ", "3 ", "4 ", "5 ", "6 ", "7 ", "8 ", "9 " }
  for i = 1, 9 do
    if tags[i].windows > 0 then
      tagnames[tags[i].id] = "`" .. tags[i].id .. " "
    else
      tagnames[tags[i].id] = " " .. tags[i].id .. " "
    end
  end

  local mode = "[?] "
  if current.tiled_layout == "master" then mode = " []= "
  elseif current.tiled_layout == "monocle" then mode = " [M] "
  end

  local window = hl.get_active_window()
  local window_title
  if window == nil then window_title = ""
  else window_title = " " .. window.title .. " "
  end

  local str = "\z
  current|int|" .. current.id .. "\n\z
  tag_1|string|" .. tagnames[1] .. "\n\z
  tag_2|string|" .. tagnames[2] .. "\n\z
  tag_3|string|" .. tagnames[3] .. "\n\z
  tag_4|string|" .. tagnames[4] .. "\n\z
  tag_5|string|" .. tagnames[5] .. "\n\z
  tag_6|string|" .. tagnames[6] .. "\n\z
  tag_7|string|" .. tagnames[7] .. "\n\z
  tag_8|string|" .. tagnames[8] .. "\n\z
  tag_9|string|" .. tagnames[9] .. "\n\z
  mode|string|" .. mode .. "\n\z
  window|string|" .. window_title .. "\n\z
  "
  file:write(str)
  file:close()
end

local function set_layout(layout)
  local workspace = hl.get_active_special_workspace() or hl.get_active_workspace()
  if not workspace then return end
  hl.workspace_rule({ workspace = workspace.addressable_name, layout = layout })
  hl.timer(function() update_tags_cache() end, { timeout = 1, type = "oneshot" })
end

local function resize(amt)
  local workspace = hl.get_active_special_workspace() or hl.get_active_workspace()
  if not workspace then return end
  if workspace.tiled_layout ~= "master" then return end

  local current = hl.get_active_window()
  size = current.size
  size.x = size.x + amt
  hl.dispatch(hl.dsp.window.resize(size))
end

local mainMod = "SUPER"

-- https://wiki.hypr.land/configuring/core/binds/ for more
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("wmenu-run"))
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd("bash /home/colin/.dotfiles/scripts/ansiicolor"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("bash /home/colin/.dotfiles/scripts/emojiselect"))

hl.bind(mainMod .. " + T", function() set_layout("master") end)
hl.bind(mainMod .. " + M", function() set_layout("monocle") end)
hl.bind(mainMod .. " + SHIFT + SPACE", function() set_floating("toggle") end)
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ action = "toggle" }))

hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd("foot"))
hl.bind(mainMod .. " + SEMICOLON", hl.dsp.exec_cmd("firefox"))

hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + ESCAPE", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.exec_cmd("waylock"))

hl.bind(mainMod .. " + j",  hl.dsp.window.cycle_next({ tiled = true }))
hl.bind(mainMod .. " + k",  hl.dsp.window.cycle_next({ tiled = true, next = false }))

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("bash /home/colin/.dotfiles/scripts/volctl up 5"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("bash /home/colin/.dotfiles/scripts/volctl down 5"), { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("bash /home/colin/.dotfiles/scripts/volctl togglemute"), { locked = true, repeating = true })

hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("bash /home/colin/.dotfiles/scripts/brightctl 10%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("bash /home/colin/.dotfiles/scripts/brightctl 10%-"), { locked = true, repeating = true })

hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

hl.bind(mainMod .. " + b", hl.dsp.exec_cmd("bash /home/colin/.dotfiles/scripts/power"))

hl.bind(mainMod .. " + SHIFT + P", hl.dsp.exec_cmd("bash /home/colin/.dotfiles/scripts/hyprprop"))

hl.bind("PRINT", hl.dsp.exec_cmd("bash /home/colin/.dotfiles/scripts/screenshotscreen.sh"), { locked = true })
hl.bind("CTRL + PRINT", function()
  win = hl.get_active_window()
  geo = win.at.x .. "," .. win.at.y .. " " .. win.size.x .. "x" .. win.size.y
  hl.dispatch(hl.dsp.exec_cmd("bash /home/colin/.dotfiles/scripts/screenshotwindow.sh '" .. geo .. "'"))
end, { locked = true })

for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key, function()
      hl.dispatch(hl.dsp.focus({ workspace = i}))
      update_tags_cache()
    end)
    hl.bind(mainMod .. " + SHIFT + " .. key, function()
      hl.dispatch(hl.dsp.window.move({ workspace = i, follow = false }))
      update_tags_cache()
    end)
end

hl.bind(mainMod .. " + mouse:272", function()
  set_floating()
  hl.dispatch(hl.dsp.window.drag())
end)
hl.bind(mainMod .. " + mouse:273", function()
  set_floating()
  hl.dispatch(hl.dsp.window.resize())
end)

hl.bind(mainMod .. " + L", function() resize(100) end, { repeating = true })
hl.bind(mainMod .. " + H", function() resize(-100) end, { repeating = true })
hl.bind(mainMod .. " + Z", function()
  local win = hl.get_active_window()
  hl.dispatch(hl.dsp.layout("swapwithmaster master"))
  hl.dispatch(hl.dsp.focus({ window = win }))
end)

-- https://wiki.hypr.land/configuring/core/rules/

hl.window_rule({
  -- Fix some dragging issues with XWayland
  name  = "fix-xwayland-drags",
  match = {
    class      = "^$",
    title      = "^$",
    xwayland   = true,
    float      = true,
    fullscreen = false,
    pin        = false,
  },

  no_focus = true,
})

hl.window_rule({
  match = { class = "firefox" },
  workspace = "2 silent"
})
hl.window_rule({
  match = { class = "Aseprite" },
  workspace = "3 silent"
})
hl.window_rule({
  match = { class = "org.mapeditor.tiled" },
  workspace = "3 silent"
})
hl.window_rule({
  match = { class = "org.freecad.FreeCAD" },
  workspace = "3 silent"
})
hl.window_rule({
  match = { class = "blender" },
  workspace = "3 silent"
})
hl.window_rule({
  match = { class = "orca-slicer" },
  workspace = "3 silent"
})
hl.window_rule({
  match = { class = "PandoraLauncher" },
  workspace = "4 silent"
})
hl.window_rule({
  match = { class = "com.mojang.minecraft" },
  workspace = "4 silent"
})
hl.window_rule({
  match = { class = "steam" },
  workspace = "4 silent"
})
hl.window_rule({
  match = { class = "discord" },
  workspace = "8 silent"
})
hl.window_rule({
  match = { class = "Spotify" },
  workspace = "9 silent"
})

for i = 1, 9 do
  hl.workspace_rule({ workspace = i, persistent = true })
end

hl.on("window.open", function() update_tags_cache() end)
hl.on("window.close", function()
  hl.timer(function() update_tags_cache() end, { timeout = 1, type = "oneshot" })
end)
hl.on("window.title", function() update_tags_cache() end)
hl.on("hyprland.start", function()
  hl.timer(function() update_tags_cache() end, { timeout = 1, type = "oneshot" })
end)

-- https://wiki.hypr.land/configuring/core/advanced-configuration/permissions/

hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")

require("lhyprland")
