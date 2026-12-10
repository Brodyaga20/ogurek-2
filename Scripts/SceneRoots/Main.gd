extends Node2D


func _on_new_game_button_pressed() -> void:
	start_new_game()

func start_new_game():
	pass

func _on_continue_button_pressed() -> void:
	open_games_list()

func open_games_list():
	get_tree().change_scene_to_file("res://Scenes/CharacterList.tscn")

func _on_settings_button_pressed() -> void:
	open_settings()

func open_settings():
	SaveSystem.add_new_character("aboba")
	pass

func _on_exit_button_pressed() -> void:
	get_tree().quit()
