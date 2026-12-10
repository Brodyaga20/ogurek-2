extends Control

var selected_char_id = null  # ID выбранного персонажа

const TEX_NORMAL   = preload("res://Resources/Textures/Menu/CharacterList/CharButtonNormal.png")
const TEX_HOVER    = preload("res://Resources/Textures/Menu/CharacterList/CharButtonHover.png")
const TEX_PRESSED  = preload("res://Resources/Textures/Menu/CharacterList/CharButtonPressed.png")
var button_group: ButtonGroup

@onready var grid = $VBoxContainer/CharactersGrid

func _ready():
	GameState.meta_changed.connect(update_characters_grid)
	update_ui_buttons()
	button_group = ButtonGroup.new()
	button_group.allow_unpress = false   # нельзя "отжать" кликом по той же кнопке
	beta_grid()
	#update_characters_grid()

func beta_grid():
	$ItemList.clear()
	var ids = GameState.meta.character_ids
	for id in ids:
		var c = SaveSystem.load_character(id)
		$ItemList.add_item(c.name)
	

func update_characters_grid():
	for child in grid.get_children():
		child.queue_free()
	
	if GameState.meta == null:
		return
		
	var ids = GameState.meta.character_ids
	
	for id in ids:
		var c = SaveSystem.load_character(id)
		if c == null:
			continue # Пропускаем, если файл персонажа потерян или поврежден
			
		var button := TextureButton.new()
		configure_char_button(button, id)
		configure_text(button, c)
		grid.add_child(button)

func configure_char_button(button: TextureButton, id: int) -> TextureButton:
	button.toggle_mode  = true
	button.button_group = button_group
	button.texture_normal        = TEX_NORMAL
	button.texture_hover         = TEX_HOVER
	button.texture_pressed       = TEX_PRESSED
	button.texture_focused       = TEX_PRESSED
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.size_flags_vertical   = Control.SIZE_EXPAND_FILL
	button.pressed.connect(_on_card_pressed.bind(id))
	return button

func configure_text(button: TextureButton, c: CharacterData) -> TextureButton:
	var text := Label.new()
	arrange(text, button)
	var name = c.name
	text.text = str(name)
	button.add_child(text)
	return button

func arrange(text: Label, card: TextureButton) -> Label:
	var my_font = load("res://assets/fonts/cinzel_bold.ttf")
	text.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	text.vertical_alignment   = VERTICAL_ALIGNMENT_CENTER
	text.size = card.texture_normal.get_size()
	text.add_theme_font_size_override("font_size", 30)
	text.add_theme_font_override("font", my_font)
	return text

func update_ui_buttons():
	$Create.disabled    = !GameState.can_create_character()
	#$Play.disabled      = (selected_char_id == null)
	#$Delete.disabled    = (selected_char_id == null)
	#$CharSheet.disabled = (selected_char_id == null)

func _on_card_pressed(char_id: int):
	selected_char_id = char_id
	var character = SaveSystem.load_character(char_id)
	GameState.set_player_character(character)
	update_ui_buttons()

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Menu.tscn")

func _disconnect_from_server():
	GameState.is_connected_to_server = false
	GameState.remote_characters.clear()
	GameState.current_peer_id = null
	if multiplayer.multiplayer_peer:
		multiplayer.multiplayer_peer.close()
		multiplayer.multiplayer_peer = null

func _on_delete_pressed() -> void:
	GameState.delete_character(selected_char_id)
	selected_char_id = null
	beta_grid()
	#update_characters_grid()
	#update_ui_buttons()

func _on_char_sheet_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/profile.tscn")

func _on_play_pressed() -> void:
	if selected_char_id != null:
		GameState.current_character_id = selected_char_id
		GameState.master_mode = false
		get_tree().change_scene_to_file("res://scenes/connect_menu.tscn")
		return
	if GameState.master_mode:
		get_tree().change_scene_to_file("res://scenes/profile.tscn")
	else:
		get_tree().change_scene_to_file("res://scenes/connect_menu.tscn")

func _on_create_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/class_select.tscn")
	pass # Replace with function body.


func _on_item_list_item_selected(index: int) -> void:
	print(GameState.meta.character_ids[index])
	selected_char_id = GameState.meta.character_ids[index]
