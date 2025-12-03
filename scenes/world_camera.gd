class_name WorldCamera
extends Camera2D


@export var target: Node2D



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	position = target.global_position
