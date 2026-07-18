extends Control


# Called when the node enters the scene tree for the first time.


func _on_game_options_pressed() -> void:
	pass # Replace with function body.




func _on_display_pressed() -> void:
	pass # Replace with function body.


func _on_audio_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/audio.tscn")


func _on_key_bindings_pressed() -> void:
	pass # Replace with function body.


func _on_controller_settings_pressed() -> void:
	pass # Replace with function body.
	


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
