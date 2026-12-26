local speed = require("scripts.speed")

local gui = {}

local PREFIX = "adjustable_exoskeleton_"
gui.names = {
  window = PREFIX .. "window",
  close = PREFIX .. "close",
  slider = PREFIX .. "slider",
  speed = PREFIX .. "speed",
  save = PREFIX .. "save",
}

-- While the window is open, state.draft holds the unsaved settings:
--   limit: speed in percent, or nil for "always the maximum"
--   valid: whether the number field contains a usable value
--   maximum: the maximum speed currently displayed
--   elements: the GUI elements that need updating

local function round(value)
  return math.floor(value + 0.5)
end

local function render(draft, keep_text)
  local elements = draft.elements
  local target = math.min(draft.limit or draft.maximum, draft.maximum)
  local share = math.max(1, math.min(100, round(target / draft.maximum * 100)))
  elements.maximum.caption = { "adjustable-exoskeleton.maximum", tostring(round(draft.maximum)) }
  elements.save.enabled = draft.valid
  if draft.valid then
    elements.slider.slider_value = share
    elements.current.caption = { "adjustable-exoskeleton.current", tostring(round(target)), tostring(share) }
    if not keep_text then
      elements.speed.text = tostring(round(target))
    end
  else
    elements.current.caption = { "adjustable-exoskeleton.invalid" }
  end
end

function gui.close(player, state)
  state.draft = nil
  local window = player.gui.screen[gui.names.window]
  if window then
    window.destroy()
  end
end

function gui.open(player, state, character)
  gui.close(player, state)

  local window = player.gui.screen.add({ type = "frame", name = gui.names.window, direction = "vertical" })

  local titlebar = window.add({ type = "flow", direction = "horizontal" })
  titlebar.drag_target = window
  titlebar.style.horizontal_spacing = 8
  titlebar.add({
    type = "label",
    style = "frame_title",
    caption = { "adjustable-exoskeleton.title" },
    ignored_by_interaction = true,
  })
  local drag_handle = titlebar.add({
    type = "empty-widget",
    style = "draggable_space_header",
    ignored_by_interaction = true,
  })
  drag_handle.style.horizontally_stretchable = true
  drag_handle.style.height = 24
  titlebar.add({
    type = "sprite-button",
    name = gui.names.close,
    style = "frame_action_button",
    sprite = "utility/close",
    tooltip = { "gui.close-instruction" },
  })

  local content = window.add({ type = "frame", style = "inside_shallow_frame_with_padding", direction = "vertical" })
  local maximum_label = content.add({ type = "label" })
  local row = content.add({ type = "flow", direction = "horizontal" })
  row.style.vertical_align = "center"
  row.style.horizontal_spacing = 8
  row.style.top_margin = 8
  row.style.bottom_margin = 8
  local slider = row.add({
    type = "slider",
    name = gui.names.slider,
    minimum_value = 1,
    maximum_value = 100,
    value = 100,
    value_step = 1,
    discrete_values = true,
    tooltip = { "adjustable-exoskeleton.slider-tooltip" },
  })
  slider.style.width = 260
  local speed_field = row.add({
    type = "textfield",
    name = gui.names.speed,
    numeric = true,
    allow_decimal = false,
    allow_negative = false,
    tooltip = { "adjustable-exoskeleton.speed-tooltip" },
  })
  speed_field.style.width = 70
  speed_field.style.horizontal_align = "right"
  row.add({ type = "label", caption = "%" })
  local current_label = content.add({ type = "label" })

  local footer = window.add({ type = "flow", direction = "horizontal" })
  footer.style.top_margin = 8
  local filler = footer.add({ type = "empty-widget" })
  filler.style.horizontally_stretchable = true
  local save_button = footer.add({
    type = "button",
    name = gui.names.save,
    style = "confirm_button",
    caption = { "adjustable-exoskeleton.save" },
  })

  state.draft = {
    limit = state.limit,
    valid = true,
    maximum = speed.get_maximum(character),
    elements = {
      maximum = maximum_label,
      slider = slider,
      speed = speed_field,
      current = current_label,
      save = save_button,
    },
  }
  render(state.draft)
  window.force_auto_center()
  player.opened = window
end

--- Follow equipment changes while the window is open.
function gui.refresh(player, state, character)
  local draft = state.draft
  if not draft then
    return
  end
  if not character or not draft.elements.slider.valid then
    gui.close(player, state)
    return
  end
  local maximum = speed.get_maximum(character)
  if maximum ~= draft.maximum then
    draft.maximum = maximum
    render(draft)
  end
end

function gui.slider_changed(draft)
  local share = draft.elements.slider.slider_value
  draft.valid = true
  if share >= 100 then
    draft.limit = nil
  else
    draft.limit = math.max(1, round(draft.maximum * share / 100))
  end
  render(draft)
end

function gui.text_changed(draft)
  local value = tonumber(draft.elements.speed.text)
  draft.valid = value ~= nil and value >= 1
  if draft.valid then
    -- Typing the maximum or more means the same as moving the slider all the way to the right.
    draft.limit = value < round(draft.maximum) and value or nil
  end
  -- Do not rewrite the field while the player is still typing in it.
  render(draft, true)
end

--- Returns whether the settings were saved.
function gui.save(player, state)
  local draft = state.draft
  if not (draft and draft.valid) then
    return false
  end
  state.limit = draft.limit
  gui.close(player, state)
  return true
end

return gui
