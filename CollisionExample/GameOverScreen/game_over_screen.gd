class_name GameOverScreen
extends Control


@export var animation_player: AnimationPlayer

signal finished_fading_out
signal quit_requested

var _clicked_button := false


func _on_try_again_button_pressed() -> void:
	if !_clicked_button:
		_clicked_button = true
		animation_player.play("fade_out")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	match anim_name:
		"fade_out":
			finished_fading_out.emit()


func _on_quit_button_pressed() -> void:
	quit_requested.emit()
