@tool
class_name Room
extends Node2D


const character_scene: PackedScene = preload("res://actors/character/character.tscn")
const camera_scene: PackedScene = preload("res://scenes/world_camera.tscn")


@export var spawn_point: Marker2D
@export var room_rect: Rect2i = Rect2i(0, 0, 240, 160)

@export var collision: RoomCollision

var character: Character
var camera: WorldCamera


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	## Spawn character
	character = character_scene.instantiate()
	character.world_position = spawn_point.position
	character.collision.room_collision = collision
	add_child(character)
	
	## Spawn camera
	camera = camera_scene.instantiate()
	camera.target = character.camera_center
	camera.limit_left = room_rect.position.x
	camera.limit_top = room_rect.position.y
	camera.limit_right = room_rect.end.x
	camera.limit_bottom = room_rect.end.y
	add_child(camera)


func _process(_delta: float) -> void:
	if Engine.is_editor_hint():
		queue_redraw()


func _draw() -> void:
	if Engine.is_editor_hint():
		draw_rect(room_rect, Color.RED, false, 1)
