class_name Game
extends Node2D


@export var my_button: Button


func _my_button_action() -> void:
	print("my button action was called")


func _on_my_custom_button_pressed_twice() -> void:
	print("I was pressed twice")
