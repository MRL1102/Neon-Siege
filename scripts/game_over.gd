class_name GameOver
extends CanvasLayer

signal restart_requested
signal menu_requested

var stats_label: Label

func _ready() -> void:
	var shade := ColorRect.new()
	shade.color = Color(0.03, 0.0, 0.06, 0.9)
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	shade.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(shade)
	var panel := VBoxContainer.new()
	panel.set_anchors_preset(Control.PRESET_CENTER)
	panel.position = Vector2(-250, -230)
	panel.size = Vector2(500, 460)
	panel.alignment = BoxContainer.ALIGNMENT_CENTER
	add_child(panel)
	var heading := _label("GAME OVER", 48, Color("ff668f"), HORIZONTAL_ALIGNMENT_CENTER)
	panel.add_child(heading)
	stats_label = _label("", 21, Color("d8f8ff"), HORIZONTAL_ALIGNMENT_CENTER)
	stats_label.custom_minimum_size.y = 190
	stats_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	panel.add_child(stats_label)
	var restart := _button("RESTART")
	restart.pressed.connect(func() -> void: restart_requested.emit())
	panel.add_child(restart)
	var menu := _button("MAIN MENU")
	menu.pressed.connect(func() -> void: menu_requested.emit())
	panel.add_child(menu)

func show_results(seconds: float, kills: int, level: int) -> void:
	var total := int(seconds)
	stats_label.text = "SURVIVAL TIME\n%02d:%02d\n\nENEMIES ELIMINATED\n%d\n\nLEVEL\n%d" % [total / 60, total % 60, kills, level]

func _label(value: String, size: int, color: Color, align: HorizontalAlignment) -> Label:
	var label := Label.new()
	label.text = value
	label.add_theme_font_size_override("font_size", size)
	label.add_theme_color_override("font_color", color)
	label.horizontal_alignment = align
	label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	return label

func _button(value: String) -> Button:
	var button := Button.new()
	button.text = value
	button.custom_minimum_size = Vector2(300, 54)
	button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	button.add_theme_font_size_override("font_size", 19)
	button.add_theme_color_override("font_color", Color("d8f8ff"))
	return button
