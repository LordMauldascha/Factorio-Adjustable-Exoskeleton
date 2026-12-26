data:extend({
  {
    type = "shortcut",
    name = "adjustable-exoskeleton-settings",
    order = "z[adjustable-exoskeleton]-a[settings]",
    action = "lua",
    icon = "__adjustable_exoskeleton__/graphics/icons/settings.png",
    icon_size = 64,
    small_icon = "__adjustable_exoskeleton__/graphics/icons/settings.png",
    small_icon_size = 64,
  },
  {
    type = "shortcut",
    name = "adjustable-exoskeleton-toggle",
    order = "z[adjustable-exoskeleton]-b[toggle]",
    action = "lua",
    toggleable = true,
    associated_control_input = "adjustable-exoskeleton-toggle",
    icon = "__adjustable_exoskeleton__/graphics/icons/toggle.png",
    icon_size = 64,
    small_icon = "__adjustable_exoskeleton__/graphics/icons/toggle.png",
    small_icon_size = 64,
  },
})
