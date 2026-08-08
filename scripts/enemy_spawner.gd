class_name EnemySpawner
extends Node

const SPAWN_PADDING := 100.0
const MIN_DISTANCE := 560.0
const MAX_DISTANCE := 700.0
const ARENA_SIZE := Vector2(2400, 1600)

var player: NeonPlayer
var game: Node2D
var elapsed := 0.0
var spawn_timer := 0.8

func setup(owner_game: Node2D, target_player: NeonPlayer) -> void:
	game = owner_game
	player = target_player

func _process(delta: float) -> void:
	if not is_instance_valid(player) or not player.alive:
		return
	elapsed += delta
	spawn_timer -= delta
	if spawn_timer <= 0.0:
		spawn_enemy()
		spawn_timer = get_spawn_interval()

func get_spawn_interval() -> float:
	if elapsed < 30.0:
		return 1.2
	if elapsed < 60.0:
		return 0.9
	if elapsed < 90.0:
		return 0.7
	return 0.5

func get_speed_multiplier() -> float:
	return 1.0 + floor(elapsed / 30.0) * 0.10

func spawn_enemy() -> void:
	var enemy: NeonEnemy = preload("res://scenes/enemy.tscn").instantiate()
	enemy.global_position = get_spawn_position()
	enemy.setup(player, get_speed_multiplier())
	game.add_enemy(enemy)

func get_spawn_position() -> Vector2:
	var angle := randf_range(0.0, TAU)
	var distance := randf_range(MIN_DISTANCE, MAX_DISTANCE)
	var point := player.global_position + Vector2.from_angle(angle) * distance
	point.x = clamp(point.x, SPAWN_PADDING, ARENA_SIZE.x - SPAWN_PADDING)
	point.y = clamp(point.y, SPAWN_PADDING, ARENA_SIZE.y - SPAWN_PADDING)
	return point
