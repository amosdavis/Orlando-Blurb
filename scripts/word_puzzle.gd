extends PuzzleBase
class_name WordPuzzle
## A word unscramble/correction puzzle

@export var corrupted_text: String = "Helo Wrold"
@export var correct_text: String = "Hello World"
@export var hint_text: String = "Fix the typos!"

@onready var corrupted_label: Label = $VBoxContainer/CorruptedText
@onready var input_field: LineEdit = $VBoxContainer/InputField
@onready var hint_label: Label = $VBoxContainer/HintLabel
@onready var submit_button: Button = $VBoxContainer/SubmitButton
@onready var orlando_speech: Label = $VBoxContainer/OrlandoSpeech

var attempts: int = 0

func setup_puzzle() -> void:
	corrupted_label.text = corrupted_text
	hint_label.text = hint_text
	input_field.placeholder_text = "Type the corrected text..."
	orlando_speech.text = '"Hmm, this text seems... off. Can you fix it?"'

	input_field.text_submitted.connect(_on_text_submitted)
	submit_button.pressed.connect(_on_submit_pressed)

func check_solution() -> bool:
	var player_answer = input_field.text.strip_edges()
	return player_answer.to_lower() == correct_text.to_lower()

func _on_text_submitted(_text: String) -> void:
	_on_submit_pressed()

func _on_submit_pressed() -> void:
	attempts += 1

	if check_solution():
		solve_puzzle()
	else:
		# Wrong answer feedback
		shake_input()
		update_orlando_hint()

func shake_input() -> void:
	var original_pos = input_field.position
	var tween = create_tween()
	tween.tween_property(input_field, "position:x", original_pos.x + 10, 0.05)
	tween.tween_property(input_field, "position:x", original_pos.x - 10, 0.05)
	tween.tween_property(input_field, "position:x", original_pos.x + 5, 0.05)
	tween.tween_property(input_field, "position:x", original_pos.x, 0.05)

func update_orlando_hint() -> void:
	var hints = [
		'"Not quite... Look more carefully at the letters."',
		'"Almost there! Check the spelling again."',
		'"Take your time. Sound it out."',
		'"The answer is close to what you see, but correct."',
	]
	orlando_speech.text = hints[min(attempts - 1, hints.size() - 1)]
