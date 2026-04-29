class_name Player
extends Node2D


@export var movement_speed := 50.0

var is_dead := false:
	set(new_val):
		is_dead = new_val
		visible = !is_dead


signal damaged(damage_amount)


func _physics_process(delta: float) -> void:
	
	if is_dead:
		return
	
	var _movement_vector := Vector2.ZERO
	
	if Input.is_action_pressed("move_up"):
		_movement_vector += Vector2.UP
	if Input.is_action_pressed("move_down"):
		_movement_vector += Vector2.DOWN
	if Input.is_action_pressed("move_left"):
		_movement_vector += Vector2.LEFT
	if Input.is_action_pressed("move_right"):
		_movement_vector += Vector2.RIGHT
	
	var _motion := _movement_vector.normalized() * movement_speed * delta
	global_position += _motion


func _on_area_2d_area_entered(area: Area2D) -> void:
	var area_parent: Node = area.get_parent()
	if area_parent is DamagingArea:
		var _damage := area_parent.damage as int
		damaged.emit(_damage)
