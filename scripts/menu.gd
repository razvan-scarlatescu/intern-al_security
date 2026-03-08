extends Control

@onready var inbox_button = $CentralPanel/ButtonContainer/InboxButton
@onready var exit_button = $CentralPanel/ButtonContainer/ExitButton

func _ready():
	print("Loading Main Menu ...")
	inbox_button.pressed.connect(_on_inbox_pressed)
	exit_button.pressed.connect(_on_exit_pressed)
	print("Loading Main Menu ... DONE")

func _on_inbox_pressed():
	print("Opening Inbox...")
	get_tree().change_scene_to_file("res://scenes/EmailScene.tscn")

func _on_exit_pressed():
	print("Exiting game...")
	get_tree().quit()
