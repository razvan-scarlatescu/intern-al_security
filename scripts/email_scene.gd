extends Control

# Email data
var emails = []
var current_email_index = 0
var score = 0

# Add this near the top with other variables
var summary_data = {
	"emails_analyzed": 0,
	"correct_answers": 0,
	"level": 1
}

# References to UI elements
@onready var label_from = $VBoxContainer/EmailHeader/VBoxContainer/From
@onready var label_subject = $VBoxContainer/EmailHeader/VBoxContainer/Subject
@onready var label_content = $VBoxContainer/EmailBody/Content
@onready var label_email_count = $VBoxContainer/MarginContainer/HBoxContainer/EmailCount
@onready var label_score = $VBoxContainer/MarginContainer/HBoxContainer/Score
@onready var label_current_level = $VBoxContainer/MarginContainer/HBoxContainer/CurrentLevel
@onready var button_accept = $VBoxContainer/MarginContainer/HBoxContainer/ButtonAccept
@onready var button_reject = $VBoxContainer/MarginContainer/HBoxContainer/ButtonReject

func _ready():
	print("Loading Email Scene ..." + str(Global.current_level))
	# Load emails for the current level
	load_emails(Global.current_level)
	
	# Connect button signals
	button_accept.pressed.connect(_on_accept_pressed)
	button_reject.pressed.connect(_on_reject_pressed)
	
	# Display the first email
	display_current_email()
	
	print("Loading Email Scene ... DONE")

func load_emails(level: int):
	var file_path = "res://data/emails_level" + str(level) + ".json"
	print("Loading res://data/emails_level" + str(level) + ".json")
	
	# Check if file exists
	if not FileAccess.file_exists(file_path):
		print("ERROR: File not found: " + file_path)
		return
	
	# Open and read the JSON file
	var file = FileAccess.open(file_path, FileAccess.READ)
	if file == null:
		print("ERROR: Could not open file: " + file_path)
		return
	
	var json_text = file.get_as_text()
	file.close()
	
	# Parse JSON
	var json = JSON.new()
	var parse_result = json.parse(json_text)
	
	if parse_result != OK:
		print("ERROR: Failed to parse JSON from: " + file_path)
		print("Error at line " + str(json.get_error_line()) + ": " + json.get_error_message())
		return
	
	emails = json.data
	
	# le sortam intr o oridne aleatoare
	emails.shuffle()

	print("Loaded " + str(emails.size()) + " emails from level " + str(level))

func display_current_email():
	if emails.size() == 0:
		print("ERROR: No emails loaded!")
		return
	
	if current_email_index >= emails.size():
		# All emails completed for this level
		show_level_complete()
		return
	
	var email = emails[current_email_index]
	
	# Update UI with email data
	label_from.text = "From: " + email["from"]
	label_subject.text = "Subject: " + email["subject"]
	label_content.text = email["content"]
	
	# Update email counter (1/5, 2/5, etc.)
	label_email_count.text = "Email " + str(current_email_index + 1) + " / " + str(emails.size())
	
	# Update score
	label_score.text = "Score: " + str(score)
	
	# Update level
	label_current_level.text = "Level: " + str(Global.current_level)
	
	print("Displaying email " + str(current_email_index + 1) + "/" + str(emails.size()) + ":" + str(email))

func _on_accept_pressed():
	print("accept")
	check_answer(false)  # Accept means NOT phishing

func _on_reject_pressed():
	print("reject")
	check_answer(true)  # Reject means IS phishing

func check_answer(user_thinks_phishing: bool):
	if emails.size() == 0 or current_email_index >= emails.size():
		return
	
	var email = emails[current_email_index]
	var is_actually_phishing = email["is_phishing"]
	
	# Check if answer is correct
	if user_thinks_phishing == is_actually_phishing:
		print("CORRECT!")
		score += 1
		show_feedback(true)
	else:
		print("WRONG!")
		show_feedback(false)
	
	# Move to next email after a short delay
	await get_tree().create_timer(1.5).timeout
	next_email()

func show_feedback(correct: bool):
	# You can add visual feedback here (e.g., flash green/red)
	if correct:
		print("✓ Correct answer! Score: " + str(score))
	else:
		print("✗ Wrong answer! Score: " + str(score))

func next_email():
	current_email_index += 1
	
	if current_email_index < emails.size():
		# Display next email
		display_current_email()
	else:
		# Level complete
		show_level_complete()

func show_level_complete():
	print("Level complete!")
	print("Final Score: " + str(score) + " / " + str(emails.size()))
	
	var summary_scene = load("res://scenes/SummaryScene.tscn").instantiate()
	
	# Add to tree FIRST
	get_tree().root.add_child(summary_scene)
	
	# THEN set results (now it's in the tree)
	summary_scene.set_results(emails.size(), score, Global.current_level)
	
	# Clean up current scene
	get_tree().current_scene.queue_free()
	get_tree().current_scene = summary_scene
