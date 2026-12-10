# meta_profile.gd
class_name MetaProfile
extends RefCounted

var character_ids: Array[int] = []
var current_character_id: int = -1

func to_dict() -> Dictionary:

	return {
		"character_ids": character_ids.duplicate(),
		"current_character_id": current_character_id,
	}

static func from_dict(raw: Dictionary) -> MetaProfile:
	var m := MetaProfile.new()
	m.current_character_id = int(raw.get("current_character_id", -1))
	for id in raw.get("character_ids", []):
		m.character_ids.append(int(id))
	return m

# --- Мутации ---

func add_character_id(id: int) -> void:
	if id not in character_ids:
		character_ids.append(id)
	current_character_id = id

func remove_character_id(id: int) -> void:
	character_ids.erase(id)
	if current_character_id == id:
		current_character_id = -1

func next_character_id() -> int:
	# +1 к максимальному — счётчик монотонный, id не переиспользуются
	var max_id := 0
	for id in character_ids:
		max_id = max(max_id, id)
	return max_id + 1
