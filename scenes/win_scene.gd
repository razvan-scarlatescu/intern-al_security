extends Control

@onready var restart_button = $MainContainer/ButtonContainer/RestartButton

func _ready() -> void:
	print("Loading Win Scene ...")
	if restart_button:
		restart_button.pressed.connect(_on_restart_pressed)


func _on_restart_pressed():
	print("Restarting game ...")
	Global.current_level = 1
	get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")
