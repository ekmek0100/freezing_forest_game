extends Control

@export_file_path("*.tscn") var on_start_clicked_scene_load: String = ""

func _ready() -> void:
	# Butonları isimlerine göre bulup sinyallerini bağlıyoruz
	$"VBoxContainer/play".pressed.connect(_on_start_game_pressed)
	$"VBoxContainer/exit".pressed.connect(_on_exit_pressed)

func _on_start_game_pressed() -> void:
	if on_start_clicked_scene_load.is_empty(): printerr("PLEASE set the scene to load"); return
	get_tree().change_scene_to_file(on_start_clicked_scene_load)

func _on_exit_pressed() -> void:
	get_tree().quit()
