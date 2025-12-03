class_name WorldMachine
extends Node2D


static var menu_is_open: bool = false

@export var ui: UI
@export var initial_room_scene: PackedScene

var room: Room


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	room = initial_room_scene.instantiate()
	add_child(room)
	
	ui.character = room.character


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed(&"open_menu"):
		if menu_is_open:
			ui.close_menu()
			menu_is_open = false
		else:
			ui.open_menu()
			menu_is_open = true
