extends Node2D

const PLAYER_SCENE := preload("res://scenes/player.tscn")
const BULLET_SCENE := preload("res://scenes/bullet.tscn")
const ORB_SCENE := preload("res://scenes/experience_orb.tscn")
const HUD_SCENE := preload("res://scenes/hud.tscn")
const UPGRADE_SCENE := preload("res://scenes/upgrade_menu.tscn")
const GAME_OVER_SCENE := preload("res://scenes/game_over.tscn")
const ARENA_SIZE := Vector2(2400, 1600)

var player: NeonPlayer
var spawner: EnemySpawner
var hud: NeonHUD
var elapsed := 0.0
var kills := 0
var game_ended := false
var damage_flash := 0.0

func _ready() -> void:
	randomize()
	player = PLAYER_SCENE.instantiate()
	player.global_position = ARENA_SIZE / 2.0
	add_child(player)
	player.shoot_requested.connect(_spawn_bullet)
	player.health_changed.connect(_on_health_changed)
	player.experience_changed.connect(_on_experience_changed)
	player.level_up.connect(_on_level_up)
	player.player_died.connect(_on_player_died)
	hud = HUD_SCENE.instantiate()
	add_child(hud)
	hud.update_health(player.hp, player.max_hp)
	hud.update_experience(player.current_exp, player.exp_required, player.level)
	hud.update_kills(kills)
	spawner = EnemySpawner.new()
	add_child(spawner)
	spawner.setup(self, player)
	queue_redraw()

func _process(delta: float) -> void:
	if game_ended:
		return
	elapsed += delta
	damage_flash = maxf(0.0, damage_flash - delta)
	hud.update_time(elapsed)
	queue_redraw()

func add_enemy(enemy: NeonEnemy) -> void:
	add_child(enemy)
	enemy.enemy_died.connect(_on_enemy_died)

func _spawn_bullet(origin: Vector2, direction: Vector2, damage: int, speed: float) -> void:
	var bullet: NeonBullet = BULLET_SCENE.instantiate()
	bullet.global_position = origin
	bullet.setup(direction, damage, speed)
	add_child(bullet)

func _on_enemy_died(position: Vector2, exp_value: int) -> void:
	kills += 1
	hud.update_kills(kills)
	var orb: ExperienceOrb = ORB_SCENE.instantiate()
	orb.global_position = position
	orb.setup(player, exp_value)
	add_child(orb)

func _on_health_changed(current: int, maximum: int) -> void:
	hud.update_health(current, maximum)
	if current < maximum:
		damage_flash = 0.13

func _on_experience_changed(current: int, required: int, level: int) -> void:
	hud.update_experience(current, required, level)

func _on_level_up(_new_level: int) -> void:
	get_tree().paused = true
	var menu: UpgradeMenu = UPGRADE_SCENE.instantiate()
	add_child(menu)
	menu.upgrade_selected.connect(_on_upgrade_selected.bind(menu))

func _on_upgrade_selected(id: String, menu: UpgradeMenu) -> void:
	player.apply_upgrade(id)
	menu.queue_free()
	get_tree().paused = false

func _on_player_died() -> void:
	if game_ended:
		return
	game_ended = true
	await get_tree().create_timer(0.42, true).timeout
	get_tree().paused = true
	var overlay: GameOver = GAME_OVER_SCENE.instantiate()
	add_child(overlay)
	overlay.show_results(elapsed, kills, player.level)
	overlay.restart_requested.connect(_restart)
	overlay.menu_requested.connect(_return_to_menu)

func _restart() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()

func _return_to_menu() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")

func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, ARENA_SIZE), Color("070b18"))
	var grid := Color("172744")
	for x in range(0, int(ARENA_SIZE.x) + 1, 80):
		draw_line(Vector2(x, 0), Vector2(x, ARENA_SIZE.y), grid, 1.0)
	for y in range(0, int(ARENA_SIZE.y) + 1, 80):
		draw_line(Vector2(0, y), Vector2(ARENA_SIZE.x, y), grid, 1.0)
	draw_rect(Rect2(Vector2.ZERO, ARENA_SIZE), Color("34567e"), false, 5.0)
	if damage_flash > 0.0:
		draw_rect(Rect2(Vector2.ZERO, ARENA_SIZE), Color(1.0, 0.05, 0.2, damage_flash * 0.38))
