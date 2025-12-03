class_name RoomTile
extends RefCounted


var tile_data: TileData
var layer: int

func _init(tile_data: TileData, layer: int) -> void:
	self.tile_data = tile_data
	self.layer = layer
