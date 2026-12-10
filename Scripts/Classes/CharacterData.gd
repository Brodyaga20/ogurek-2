class_name CharacterData
extends RefCounted

var name: String = ""
var money: int = 0
var id: = 0

func _init() -> void:
	id = 0
	name = ""
	money = 0

func load_from_dict(raw: Dictionary) -> void:
	name = raw.get("name", "")
	id = int(raw.get("id", 0))
	money = int(raw.get("money", 0))

func to_dict() -> Dictionary:
	return {
		"id": id,
		"name": name,
		"money": money
	}
	

static func from_dict(raw: Dictionary) -> CharacterData:
	var p := CharacterData.new()
	p.load_from_dict(raw)
	return p
