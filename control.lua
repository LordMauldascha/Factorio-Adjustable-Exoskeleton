--[[
	Part of the 'Adjustable Exoskeleton' mod.

	See LICENSE.txt in the root mod folder for licensing details.
--]]
local gui = require("scripts.gui")
local speed = require("scripts.speed")

local SETTINGS_SHORTCUT = "adjustable-exoskeleton-settings"
-- Name of both the shortcut and the hotkey.
local TOGGLE_SHORTCUT = "adjustable-exoskeleton-toggle"

-- storage.players[player_index]:
--   enabled: whether the limit is switched on
--   limit: speed in percent, or nil for "always the maximum"
--   character: the character the limit is currently applied to
--   draft: unsaved settings of the open window, see scripts/gui.lua

local function init_storage()
  storage.players = storage.players or {}
end

local function get_state(player_index)
  local state = storage.players[player_index]
  if not state then
    state = { enabled = false }
    storage.players[player_index] = state
  end
  return state
end

local function update_player(player)
  local state = get_state(player.index)
  speed.update(state, player.character)
  gui.refresh(player, state, player.character)
end

local function on_player_changed(event)
  local player = game.get_player(event.player_index)
  if player then
    update_player(player)
  end
end

local function save(player)
  local state = get_state(player.index)
  if gui.save(player, state) then
    speed.update(state, player.character)
  end
end

local function show_message(player, message)
  player.create_local_flying_text({ text = message, create_at_cursor = true })
end

local function toggle(player)
  local state = get_state(player.index)
  state.enabled = not state.enabled
  player.set_shortcut_toggled(TOGGLE_SHORTCUT, state.enabled)
  speed.update(state, player.character)
  if state.enabled and not state.limit then
    show_message(player, { "adjustable-exoskeleton.no-limit" })
  end
end

script.on_init(init_storage)
script.on_configuration_changed(init_storage)

script.on_event(defines.events.on_lua_shortcut, function(event)
  local player = game.get_player(event.player_index)
  if not player then
    return
  end
  local state = get_state(player.index)
  if event.prototype_name == SETTINGS_SHORTCUT then
    if state.draft then
      gui.close(player, state)
    elseif player.character then
      gui.open(player, state, player.character)
    else
      show_message(player, { "adjustable-exoskeleton.no-character" })
    end
  elseif event.prototype_name == TOGGLE_SHORTCUT then
    toggle(player)
  end
end)

script.on_event(TOGGLE_SHORTCUT, function(event)
  local player = game.get_player(event.player_index)
  if player then
    toggle(player)
  end
end)

script.on_event(defines.events.on_gui_click, function(event)
  local player = game.get_player(event.player_index)
  if not player then
    return
  end
  if event.element.name == gui.names.save then
    save(player)
  elseif event.element.name == gui.names.close then
    gui.close(player, get_state(player.index))
  end
end)

script.on_event(defines.events.on_gui_confirmed, function(event)
  local player = game.get_player(event.player_index)
  if player and event.element.name == gui.names.speed then
    save(player)
  end
end)

script.on_event(defines.events.on_gui_value_changed, function(event)
  local draft = get_state(event.player_index).draft
  if draft and event.element.name == gui.names.slider then
    gui.slider_changed(draft)
  end
end)

script.on_event(defines.events.on_gui_text_changed, function(event)
  local draft = get_state(event.player_index).draft
  if draft and event.element.name == gui.names.speed then
    gui.text_changed(draft)
  end
end)

script.on_event(defines.events.on_gui_closed, function(event)
  local player = game.get_player(event.player_index)
  local element = event.element
  if player and element and element.valid and element.name == gui.names.window then
    gui.close(player, get_state(player.index))
  end
end)

script.on_event({
  defines.events.on_player_armor_inventory_changed,
  defines.events.on_player_placed_equipment,
  defines.events.on_player_removed_equipment,
  defines.events.on_player_respawned,
  defines.events.on_player_controller_changed,
}, on_player_changed)

script.on_event(defines.events.on_player_removed, function(event)
  storage.players[event.player_index] = nil
end)

-- Research, energy shortage and the vanilla exoskeleton toggle change the maximum speed without
-- a usable event, so look again twice per second.
script.on_nth_tick(30, function()
  for player_index, state in pairs(storage.players) do
    if state.enabled or state.draft then
      local player = game.get_player(player_index)
      if player and player.connected then
        update_player(player)
      end
    end
  end
end)
