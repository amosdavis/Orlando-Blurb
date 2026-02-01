extends Control
class_name PuzzleBase
## Base class for all puzzle levels

signal puzzle_completed

@export var puzzle_id: String = ""
@export var next_level: String = ""
@export var story_reward: String = ""

var is_solved: bool = false

func _ready() -> void:
	setup_puzzle()

## Override this to set up your specific puzzle
func setup_puzzle() -> void:
	pass

## Override this to check if puzzle is solved
func check_solution() -> bool:
	return false

## Call this when puzzle is solved
func solve_puzzle() -> void:
	if is_solved:
		return

	is_solved = true
	GameManager.complete_puzzle(puzzle_id)

	if story_reward != "":
		GameManager.unlock_story(story_reward)

	puzzle_completed.emit()
	show_completion_screen()

func show_completion_screen() -> void:
	# Create completion overlay
	var overlay = ColorRect.new()
	overlay.color = Color(0, 0, 0, 0.8)
	overlay.set_anchors_preset(Control.PRESET_FULL_RECT)
	overlay.modulate.a = 0

	var vbox = VBoxContainer.new()
	vbox.set_anchors_preset(Control.PRESET_CENTER)
	vbox.alignment = BoxContainer.ALIGNMENT_CENTER

	var complete_label = Label.new()
	complete_label.text = "Puzzle Complete!"
	complete_label.add_theme_font_size_override("font_size", 48)
	complete_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER

	var continue_btn = Button.new()
	continue_btn.text = "Continue"
	continue_btn.custom_minimum_size = Vector2(200, 50)
	continue_btn.pressed.connect(_on_continue_pressed)

	var menu_btn = Button.new()
	menu_btn.text = "Level Select"
	menu_btn.custom_minimum_size = Vector2(200, 50)
	menu_btn.pressed.connect(_on_menu_pressed)

	vbox.add_child(complete_label)
	vbox.add_child(Control.new())  # Spacer
	vbox.add_child(continue_btn)
	vbox.add_child(menu_btn)

	overlay.add_child(vbox)
	add_child(overlay)

	# Animate in
	var tween = create_tween()
	tween.tween_property(overlay, "modulate:a", 1.0, 0.3)

func _on_continue_pressed() -> void:
	if next_level != "":
		GameManager.start_level(next_level)
	else:
		GameManager.go_to_level_select()

func _on_menu_pressed() -> void:
	GameManager.go_to_level_select()

## Utility: Shuffle an array
func shuffle_array(arr: Array) -> Array:
	var shuffled = arr.duplicate()
	shuffled.shuffle()
	return shuffled
