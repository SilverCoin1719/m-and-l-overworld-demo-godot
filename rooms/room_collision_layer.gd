class_name RoomCollisionLayer
extends TileMapLayer

## How much Z height each layer occupies.
const LAYER_HEIGHT: int = 16

## Gets the layer the RoomCollisionLayer is on.
func get_layer() -> int:
	return get_index()
