extends Node
## GameManager - Global game state and level management
## Autoloaded as singleton

signal level_completed(level_id: String)
signal puzzle_solved(puzzle_id: String)
signal story_unlocked(story_id: String)

# Current game state
var current_level: String = ""
var current_world: int = 1
var puzzles_solved: int = 0
var total_puzzles: int = 0

# Player progress
var unlocked_worlds: Array[int] = [1]
var completed_levels: Array[String] = []
var unlocked_stories: Array[String] = []

# Puzzle data loaded from JSON
var puzzle_data: Dictionary = {}

func _ready() -> void:
	load_puzzle_data()
	print("Orlando Blurb - GameManager initialized")

func load_puzzle_data() -> void:
	var file = FileAccess.open("res://data/puzzles.json", FileAccess.READ)
	if file:
		var json = JSON.new()
		var parse_result = json.parse(file.get_as_text())
		if parse_result == OK:
			puzzle_data = json.get_data()
			total_puzzles = puzzle_data.get("total_puzzles", 0)
		file.close()

func start_level(level_id: String) -> void:
	current_level = level_id
	get_tree().change_scene_to_file("res://scenes/levels/" + level_id + ".tscn")

func complete_puzzle(puzzle_id: String) -> void:
	if puzzle_id not in completed_levels:
		completed_levels.append(puzzle_id)
		puzzles_solved += 1
		puzzle_solved.emit(puzzle_id)
		SaveSystem.save_game()

func complete_level(level_id: String) -> void:
	if level_id not in completed_levels:
		completed_levels.append(level_id)
	level_completed.emit(level_id)
	SaveSystem.save_game()

func unlock_story(story_id: String) -> void:
	if story_id not in unlocked_stories:
		unlocked_stories.append(story_id)
		story_unlocked.emit(story_id)
		SaveSystem.save_game()

func unlock_world(world_num: int) -> void:
	if world_num not in unlocked_worlds:
		unlocked_worlds.append(world_num)
		SaveSystem.save_game()

func is_level_completed(level_id: String) -> bool:
	return level_id in completed_levels

func get_progress_percentage() -> float:
	if total_puzzles == 0:
		return 0.0
	return (float(puzzles_solved) / float(total_puzzles)) * 100.0

func return_to_menu() -> void:
	current_level = ""
	get_tree().change_scene_to_file("res://scenes/ui/main_menu.tscn")

func go_to_level_select() -> void:
	get_tree().change_scene_to_file("res://scenes/ui/level_select.tscn")
