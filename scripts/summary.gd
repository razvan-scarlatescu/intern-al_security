extends Control

# Results data
var emails_analyzed = 0
var correct_answers = 0
var wrong_answers = 0
var percentage = 0.0


# UI References
@onready var score_label = $MainContainer/ResultsPanel/ResultsContainer/ScoreLabel
@onready var correct_label = $MainContainer/ResultsPanel/ResultsContainer/CorrectLabel
@onready var wrong_label = $MainContainer/ResultsPanel/ResultsContainer/WrongLabel
@onready var tip_text = $MainContainer/TipsPanel/TipsContainer/TipText
@onready var back_button = $MainContainer/ButtonContainer/BackButton
@onready var next_level_button = $MainContainer/ButtonContainer/NextLevelButton

# Educational tips array
var phishing_tips = [
	"Phishing emails often create a sense of urgency to pressure you into quick action.",
	"Check the sender's email address carefully - phishers often use similar-looking domains.",
	"Legitimate companies never ask for passwords or sensitive information via email.",
	"Hover over links (don't click!) to see the real URL destination.",
	"Poor grammar and spelling mistakes are common red flags in phishing emails.",
	"Be suspicious of generic greetings like 'Dear Customer' instead of your name.",
	"Phishing emails often threaten account closure or legal action to create panic.",
	"Verify suspicious emails by contacting the company directly through their official website."
]

func _ready():
	print("Loading Summary Scene ...")
	# Connect button signals
	if back_button:
		back_button.pressed.connect(_on_back_pressed)
	if next_level_button:
		next_level_button.pressed.connect(_on_next_level_pressed)
	
	# Show random tip
	show_random_tip()
	
	print("Loading Summary Scene ... DONE")

func set_results(analyzed: int, correct: int, level: int):
	"""Call this function from EmailScene to pass the results"""
	emails_analyzed = analyzed
	correct_answers = correct
	wrong_answers = analyzed - correct
	percentage = 0.0
	if emails_analyzed > 0:
		percentage = (float(correct_answers) / float(emails_analyzed)) * 100.0
	
	print("=== SUMMARY SET_RESULTS CALLED ===")
	print("Analyzed: " + str(emails_analyzed))
	print("Correct: " + str(correct_answers))
	print("Wrong: " + str(wrong_answers))
	print("==================================")
	
	# Update display
	display_results()

func display_results():
	print("=== DISPLAY_RESULTS START ===")
	
	# FORCE update - set text directly
	score_label.text = "Your Score: " + str(correct_answers) + "/" + str(emails_analyzed)
	correct_label.text = "✓ Correct: " + str(correct_answers)
	wrong_label.text = "✗ Wrong: " + str(wrong_answers)
	
	print("WrongLabel set to: " + wrong_label.text)
	print("=== DISPLAY_RESULTS END ===")
	print("Score: " + str(correct_answers) + "/" + str(emails_analyzed) + " (" + str(percentage) + "%)")

func show_random_tip():
	if tip_text:
		var random_index = randi() % phishing_tips.size()
		tip_text.text = phishing_tips[random_index]

func _on_back_pressed():
	print("Returning to main menu...")
	get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")

func _on_next_level_pressed():
	print("Loading next level...")
	
	if percentage < 100:
		print("Level failed")
		get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")
	else:
		print("Level " + str(Global.current_level) + " complete!")
		Global.current_level += 1
		
		if Global.current_level <= Global.max_level:
			get_tree().change_scene_to_file("res://scenes/EmailScene.tscn")
		else:
			get_tree().change_scene_to_file("res://scenes/WinScene.tscn")
