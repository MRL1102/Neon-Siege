class_name NeonHUD
extends CanvasLayer

var hp_bar: ProgressBar
var hp_label: Label
var time_label: Label
var kills_label: Label
var level_label: Label
var exp_bar: ProgressBar
var exp_label: Label

func _ready() -> void:
	var root := Control.new()
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(root)
	hp_label = _label("HP", 22)
	hp_label.position = Vector2(28, 24)
	root.add_child(hp_label)
	hp_bar = _bar(Vector2(255, 22), Color("38f1ce"))
	hp_bar.position = Vector2(28, 54)
	root.add_child(hp_bar)
	time_label = _label("00:00", 28, HORIZONTAL_ALIGNMENT_CENTER)
	time_label.size = Vector2(260, 40)
	time_label.position = Vector2(510, 24)
	root.add_child(time_label)
	kills_label = _label("KILLS: 0", 22, HORIZONTAL_ALIGNMENT_RIGHT)
	kills_label.size = Vector2(220, 34)
	kills_label.position = Vector2(1030, 28)
	root.add_child(kills_label)
	level_label = _label("LV. 1", 22)
	level_label.position = Vector2(28, 654)
	root.add_child(level_label)
	exp_bar = _bar(Vector2(700, 18), Color("9b7bff"))
	exp_bar.position = Vector2(96, 658)
	root.add_child(exp_bar)
	exp_label = _label("0 / 5", 16, HORIZONTAL_ALIGNMENT_RIGHT)
	exp_label.size = Vector2(170, 28)
	exp_label.position = Vector2(815, 652)
	root.add_child(exp_label)

func update_health(current: int, maximum: int) -> void:
	hp_bar.max_value = maximum
	hp_bar.value = current
	hp_label.text = "HP  %d / %d" % [current, maximum]

func update_experience(current: int, required: int, level: int) -> void:
	exp_bar.max_value = required
	exp_bar.value = current
	exp_label.text = "%d / %d" % [current, required]
	level_label.text = "LV. %d" % level

func update_time(seconds: float) -> void:
	var total := int(seconds)
	time_label.text = "%02d:%02d" % [total / 60, total % 60]

func update_kills(kills: int) -> void:
	kills_label.text = "KILLS: %d" % kills

func _label(text_value: String, font_size: int, alignment := HORIZONTAL_ALIGNMENT_LEFT) -> Label:
	var label := Label.new()
	label.text = text_value
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", Color("d8f8ff"))
	label.horizontal_alignment = alignment
	return label

func _bar(bar_size: Vector2, color: Color) -> ProgressBar:
	var bar := ProgressBar.new()
	bar.size = bar_size
	bar.show_percentage = false
	var background := StyleBoxFlat.new()
	background.bg_color = Color("15233b")
	background.border_color = Color("335077")
	background.set_border_width_all(1)
	var fill := StyleBoxFlat.new()
	fill.bg_color = color
	fill.corner_radius_top_right = 4
	fill.corner_radius_bottom_right = 4
	bar.add_theme_stylebox_override("background", background)
	bar.add_theme_stylebox_override("fill", fill)
	return bar
