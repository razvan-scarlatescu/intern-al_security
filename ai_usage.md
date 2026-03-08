# AI Usage Documentation

## Overview

AI assistance (https://chatlyai.app/) was used throughout development for brainstorming, code generation, content creation, and debugging. The developer maintained creative control and decision-making, using AI as a development accelerator.

## How AI Was Used

### Game Architecture & Planning
- Explained Godot's scene system and node hierarchy
- Recommended project structure (scenes/, scripts/, data/, assets/)
- Designed game flow and state management using Global autoload

### Code Implementation

**Example Prompts:**

*"Create a splash screen with a 2.5 second timer that transitions to main menu automatically."*

*"Load email data from JSON files and display in the UI with Accept/Reject buttons."*

*"How do I share the current level variable between different scenes in Godot?"*

*"Shuffle the emails array into random order each time."*

**AI-Generated Code Examples:**

Scene transitions:
```gdscript
func _ready():
    var timer = Timer.new()
    add_child(timer)
    timer.wait_time = 2.5
    timer.one_shot = true
    timer.timeout.connect(_on_timer_timeout)
    timer.start()

func _on_timer_timeout():
    get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")
```

JSON email loading:
```gdscript
func load_emails(level: int):
    var file_path = "res://data/emails_level" + str(level) + ".json"
    var file = FileAccess.open(file_path, FileAccess.READ)
    var json = JSON.new()
    json.parse(file.get_as_text())
    emails = json.data
    emails.shuffle()
```

Global state management:
```gdscript
extends Node

var current_level = 1
var score = 0

func next_level():
    if current_level < 10:
        current_level += 1
        return true
    return false
```

### Debugging Assistance

**Example Issues Solved:**

*"Error: Invalid access to property 'process_frame' on null instance"*
- Diagnosed timing issue with scene tree
- Solution: Add scene to tree before accessing properties

*"Wrong count always shows 1 even with 0 wrong answers"*
- Identified hardcoded label value in scene file
- Solution: Use `call_deferred("display_results")` for proper update timing

*"Background image won't load from res://assets/icons/"*
- Debugged import and file path issues
- Verified file exists and has correct extension

### Content Creation

**Generated 50 realistic emails across 10 difficulty levels:**
- Levels 1-2: 3 emails (obvious phishing indicators)
- Levels 3-4: 4 emails (moderate difficulty)
- Levels 5-6: 5 emails (subtle clues)
- Levels 7-8: 6 emails (very convincing)
- Levels 9-10: 7 emails (expert level)

Incorporated real phishing tactics:
- Typosquatting (paypaI.com)
- Subdomain tricks (paypal.com-verify.net)
- Urgency tactics
- Fake URLs

### UI/UX Implementation

**Example Prompts:**

*"Style a button to be green with rounded corners and hover effects."*

*"Make the email scene fit on screen and center the buttons."*

*"Create a summary screen showing score, correct/wrong counts, and educational tips."*

AI provided:
- Godot Theme Override instructions
- StyleBoxFlat configurations
- Layout and anchor preset guidance
- Responsive design techniques

### Documentation

Generated comprehensive documentation including:
- README with installation and export instructions
- Code comments and explanations
- This AI usage document

## Code Statistics

**Estimated breakdown:**
- AI-generated code: ~70-80%
- Human-written code: ~20-30% (integration, adjustments, testing)
- Total GDScript: ~800 lines

**What AI handled well:**
- Boilerplate and repetitive code
- JSON parsing and file I/O
- UI layout and styling
- Scene management logic

**What required human involvement:**
- Design decisions and game balance
- Quality assurance and testing
- Integration of components
- Platform-specific export configuration
- Bug fixes requiring Godot Editor

## Development Impact

**Time saved:** Estimated 60-80 hours
- Without AI: 80-100 hours
- With AI: 15-20 hours

**Key benefits:**
- Rapid prototyping and iteration
- Learning Godot while building
- Professional documentation
- Consistent code quality

## Limitations

AI could not:
- Run or test the actual game
- Access Godot Editor directly
- Handle platform-specific quirks
- Make creative/design decisions
- Replace human QA and playtesting

## Example Prompts Used

**Planning:**
- "How should I organize files for a Godot phishing detection game?"
- "Explain Godot's scene system and best practices."

**Implementation:**
- "Load JSON emails and shuffle them randomly."
- "Create a timer-based splash screen."
- "Implement perfect score requirement for level unlock."

**Debugging:**
- "Fix: wrong count displays 1 instead of 0."
- "Image won't load from assets folder."
- "How to pass level variable between scenes?"

**Content:**
- "Generate 50 phishing and legitimate emails with progressive difficulty."
- "Create educational tips about phishing detection."

**Styling:**
- "Style button like the Reject button but green."
- "Center UI elements and make them fit on screen."

## Ethical Considerations

**Transparency:** Full disclosure provided in this document and README credits

**Originality:** Game concept, design, and educational approach are original

**Learning:** AI served as a teaching tool, not just code generation

**Attribution:** Claude (Anthropic) credited in game and documentation

## Conclusion

AI significantly accelerated development while maintaining quality and educational value. The collaboration between human creativity and AI capability resulted in a functional game delivered in a fraction of typical development time.

**Tools:** Claude 3.5 Sonnet (Anthropic), Godot 4.5.1, GDScript  
**Period:** February-March 2026  
**Dev Time:** ~15-20 hours (vs. 80-100 without AI)