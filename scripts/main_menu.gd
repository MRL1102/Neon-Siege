extends Control

func _ready() -> void:
	get_tree().paused = false
	var background := ColorRect.new()
	background.color = Color("070b18")
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(background)
	var panel := VBoxContainer.new()
	panel.set_anchors_preset(Control.PRESET_CENTER)
	panel.position = Vector2(-260, -205)
	panel.size = Vector2(520, 410)
	panel.alignment = BoxContainer.ALIGNMENT_CENTER
	add_child(panel)
	var title := _text("NEON SIEGE", 62, Color("8eeeff"), HORIZONTAL_ALIGNMENT_CENTER)
	panel.add_child(title)
	var subtitle := _text("SURVIVE THE SWARM", 20, Color("9b7bff"), HORIZONTAL_ALIGNMENT_CENTER)
	panel.add_child(subtitle)
	var gap := Control.new()
	gap.custom_minimum_size.y = 80
	panel.add_child(gap)
	var play := Button.new()
	play.text = "PLAY"
	play.custom_minimum_size = Vector2(300, 68)
	play.add_theme_font_size_override("font_size", 26)
	play.add_theme_color_override("font_color", Color("d8f8ff"))
	var style := StyleBoxFlat.new()
	style.bg_color = Color("123151")
	style.border_color = Color("46d8ff")
	style.set_border_width_all(2)
	style.corner_radius_top_left = 8
	style.corner_radius_top_right = 8
	style.corner_radius_bottom_left = 8
	style.corner_radius_bottom_right = 8
	play.add_theme_stylebox_override("normal", style)
	panel.add_child(play)
	play.pressed.connect(_play)
	var controls := _text("WASD  —  MOVE\nMOUSE  —  AIM\nLEFT CLICK  —  SHOOT", 16, Color("aebfd9"), HORIZONTAL_ALIGNMENT_CENTER)
	controls.custom_minimum_size.y = 90
	controls.vertical_alignment = VERTICAL_ALIGNMENT_BOTTOM
	panel.add_child(controls)

func _play() -> void:
	get_tree().change_scene_to_file("res://scenes/game.tscn")

func _text(value: String, size: int, color: Color, align: HorizontalAlignment) -> Label:
	var label := Label.new()
	label.text = value
	label.add_theme_font_size_override("font_size", size)
	label.add_theme_color_override("font_color", color)
	label.horizontal_alignment = align
	label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	return label
