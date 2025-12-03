class_name UI
extends CanvasLayer


@export var menu: PanelContainer

@export var menu_last_focused: Button

@export var character: Character

func _ready() -> void:
	menu.hide()


func _process(_delta: float) -> void:
	$Control/VBoxContainer/Label.text = "
	position = %v
	height = %f
	layer = %s
	world_position = %v
	velocity = %v
	floor_below = %f
	" % [character.position, character.z_position, character.get_collision_layer(), character.world_position, character.velocity, character.collision.get_floor_height()]


func open_menu():
	menu.show()
	menu_last_focused.grab_focus()


func close_menu():
	menu_last_focused = get_window().gui_get_focus_owner()
	menu.hide()


func set_ability(_index: int):
	pass
