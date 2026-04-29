class_name MyCustomButton
extends Button


var _pressed_amount := 0


signal pressed_twice


func _on_pressed() -> void:
	_pressed_amount += 1
	if _pressed_amount >= 2:
		_pressed_amount = 0
		pressed_twice.emit()
