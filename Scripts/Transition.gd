extends Node2D
@export var size: Vector2
@export var finalLoc: String


func _ready() -> void:
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		GlobalVars.velocity = body.velocity
		get_tree().change_scene_to_file("res://Scenes/Locations/Catacombs.tscn")
