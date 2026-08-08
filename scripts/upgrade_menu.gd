class_name UpgradeMenu
extends CanvasLayer

signal upgrade_selected(id: String)

const UPGRADES := [
	{"id": "rapid_fire", "name": "RAPID FIRE", "description": "Fire rate +15%"},
	{"id": "swift_step", "name": "SWIFT STEP", "description": "Move speed +10%"},
	{"id": "power_shot", "name": "POWER SHOT", "description": "Bullet damage +1"},
	{"id": "vitality", "name": "VITALITY", "description": "Max HP +20 and restore 20 HP"},
	{"id": "bullet_speed", "name": "BULLET SPEED", "description": "Bullet speed +15%"}
]

func _ready() -> void:
	var shade := ColorRect.new()
	shade.color = Color(0.01, 0.02, 0.07, 0.84)
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	shade.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(shade)
	var panel := VBoxContainer.new()
	panel.set_anchors_preset(Control.PRESET_CENTER)
	panel.position = Vector2(-425, -210)
	panel.size = Vector2(850, 420)
	panel.alignment = BoxContainer.ALIGNMENT_CENTER
	add_child(panel)
	var heading := _label("LEVEL UP!", 42, Color("f7ff88"), HORIZONTAL_ALIGNMENT_CENTER)
	panel.add_child(heading)
	var prompt := _label("CHOOSE ONE UPGRADE", 17, Color("aebfd9"), HORIZONTAL_ALIGNMENT_CENTER)
	prompt.custom_minimum_size.y = 66
	panel.add_child(prompt)
	var choices := HBoxContainer.new()
	choices.alignment = BoxContainer.ALIGNMENT_CENTER
	choices.add_theme_constant_override("separation", 18)
	panel.add_child(choices)
	var pool := UPGRADES.duplicate()
	pool.shuffle()
	for i in 3:
		var data: Dictionary = pool[i]
		var option := Button.new()
		option.custom_minimum_size = Vector2(250, 185)
		option.text = "%s\n\n%s" % [data.name, data.description]
		option.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		option.add_theme_font_size_override("font_size", 18)
		option.add_theme_color_override("font_color", Color("d8f8ff"))
		option.add_theme_stylebox_override("normal", _style(Color("142947"), Color("4e7fc7")))
		option.add_theme_stylebox_override("hover", _style(Color("1d4165"), Color("8eeeff")))
		option.pressed.connect(_select_upgrade.bind(str(data.id)))
		choices.add_child(option)

func _select_upgrade(id: String) -> void:
	upgrade_selected.emit(id)

func _label(value: String, size: int, color: Color, align: HorizontalAlignment) -> Label:
	var label := Label.new()
	label.text = value
	label.add_theme_font_size_override("font_size", size)
	label.add_theme_color_override("font_color", color)
	label.horizontal_alignment = align
	label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	return label

func _style(background_color: Color, border_color: Color) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = background_color
	style.border_color = border_color
	style.set_border_width_all(2)
	style.corner_radius_top_left = 8
	style.corner_radius_top_right = 8
	style.corner_radius_bottom_left = 8
	style.corner_radius_bottom_right = 8
	style.content_margin_left = 14
	style.content_margin_right = 14
	return style
