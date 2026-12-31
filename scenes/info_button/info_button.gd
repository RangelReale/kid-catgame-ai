class_name InfoButton
extends Control

## Emitted when someone clicks or touches the button.
signal pressed

@onready var _visual: Control = $Visual


func _ready() -> void:
	_visual.draw.connect(_draw_letter)


func _gui_input(event: InputEvent) -> void:
	var mouse := event as InputEventMouseButton
	if mouse != null and mouse.pressed and mouse.button_index == MOUSE_BUTTON_LEFT:
		accept_event()
		pressed.emit()


## A white circle with the letter "i", for "information".
func _draw_letter() -> void:
	var center := _visual.size / 2.0
	var radius := minf(center.x, center.y)
	var dark := Color(0.35, 0.2, 0.1)
	_visual.draw_circle(center, radius, dark)
	_visual.draw_circle(center, radius - 1.5, Color.WHITE)
	_visual.draw_circle(center - Vector2(0.0, radius * 0.45), radius * 0.16, dark)
	_visual.draw_line(center - Vector2(0.0, radius * 0.12), center + Vector2(0.0, radius * 0.55),
			dark, radius * 0.28)
