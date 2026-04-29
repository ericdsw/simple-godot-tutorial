class_name CollisionExample
extends Node2D


@export var max_hp := 20
@export var health_label: Label
@export var player_node: Player
@export var timer: Timer
@export var ui_window: Control
@export var initial_position: Vector2
@export var game_over_scene: PackedScene


var _current_hp := 0:
	set(new_val):
		_current_hp = new_val
		_sync_hp_label()


func _ready() -> void:
	_reset_round()


func _sync_hp_label() -> void:
	health_label.text = "Current hp: %d" % _current_hp


func _reset_round() -> void:
	_current_hp = max_hp
	player_node.is_dead = false
	player_node.global_position = initial_position


func _on_player_damaged(damage_amount: int) -> void:
	_current_hp -= damage_amount
	if _current_hp <= 0:
		_current_hp = 0
		player_node.is_dead = true
		var _game_over: GameOverScreen = game_over_scene.instantiate()
		ui_window.add_child(_game_over)
		_game_over.finished_fading_out.connect(_on_game_over_finished_fading_out)
		_game_over.quit_requested.connect(_on_quit_requested)


func _on_quit_requested() -> void:
	get_tree().quit()


func _on_game_over_finished_fading_out() -> void:
	_reset_round()
