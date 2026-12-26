-- Speeds are percentages of the character's base running speed, as shown in the armor tooltip.
local speed = {}

--- The speed the character would have without our limit.
--- The engine multiplies the force bonus, the equipment bonus and the character modifier.
--- movement_bonus already accounts for missing energy and for the vanilla exoskeleton toggle.
function speed.get_maximum(character)
  local bonus = 0
  local inventory = character.get_inventory(defines.inventory.character_armor)
  if inventory and not inventory.is_empty() then
    local grid = inventory[1].grid
    bonus = grid and grid.movement_bonus or 0
  end
  return (1 + character.force.character_running_speed_modifier) * (1 + bonus) * 100
end

--- Remove the limit from the character it was last applied to.
function speed.release(state)
  local character = state.character
  if character and character.valid then
    character.character_running_speed_modifier = 0
  end
  state.character = nil
end

--- Bring the character's speed in line with the player's settings.
function speed.update(state, character)
  if state.character and state.character ~= character then
    speed.release(state)
  end
  if not (state.enabled and state.limit) then
    speed.release(state)
    return
  end
  if not character then
    return
  end
  local maximum = speed.get_maximum(character)
  local modifier = 0
  if maximum > state.limit then
    modifier = state.limit / maximum - 1
  end
  if character.character_running_speed_modifier ~= modifier then
    character.character_running_speed_modifier = modifier
  end
  state.character = character
end

return speed
