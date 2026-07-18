extends Control

func _ready() -> void:
	$"VBoxContainer/Master Slider".value = db_to_linear(AudioServer.get_bus_volume_db(0))
	$"VBoxContainer/Sound Slider".value = db_to_linear(AudioServer.get_bus_volume_db(1))
	$"VBoxContainer/Music Slider".value = db_to_linear(AudioServer.get_bus_volume_db(2))

func _on_confirm_pressed() -> void:
	AudioServer.set_bus_volume_db(0, linear_to_db($"VBoxContainer/Master Slider".value))
	AudioServer.set_bus_volume_db(1, linear_to_db($"VBoxContainer/Sound Slider".value))
	AudioServer.set_bus_volume_db(2, linear_to_db($"VBoxContainer/Music Slider".value))
	get_tree().change_scene_to_file("res://Scenes/options_menu.tscn")


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/options_menu.tscn")


func _on_master_slider_mouse_exited() -> void:
	release_focus()


func _on_sound_slider_mouse_exited() -> void:
	release_focus()


func _on_music_slider_mouse_exited() -> void:
	release_focus()
