extends Node
## SaveSystem - Handles saving and loading game progress
## Autoloaded as singleton

const SAVE_PATH = "user://orlando_blurb_save.json"

func _ready() -> void:
	load_game()

func save_game() -> void:
	var save_data = {
		"version": 1,
		"current_world": GameManager.current_world,
		"puzzles_solved": GameManager.puzzles_solved,
		"unlocked_worlds": GameManager.unlocked_worlds,
		"completed_levels": GameManager.completed_levels,
		"unlocked_stories": GameManager.unlocked_stories,
		"timestamp": Time.get_datetime_string_from_system()
	}

	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file:
		file.store_string(JSON.stringify(save_data, "\t"))
		file.close()
		print("Game saved successfully")

func load_game() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		print("No save file found, starting fresh")
		return

	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	if file:
		var json = JSON.new()
		var parse_result = json.parse(file.get_as_text())
		file.close()

		if parse_result == OK:
			var data = json.get_data()
			apply_save_data(data)
			print("Game loaded successfully")
		else:
			print("Error parsing save file")

func apply_save_data(data: Dictionary) -> void:
	GameManager.current_world = data.get("current_world", 1)
	GameManager.puzzles_solved = data.get("puzzles_solved", 0)

	var worlds = data.get("unlocked_worlds", [1])
	GameManager.unlocked_worlds.clear()
	for w in worlds:
		GameManager.unlocked_worlds.append(int(w))

	var levels = data.get("completed_levels", [])
	GameManager.completed_levels.clear()
	for l in levels:
		GameManager.completed_levels.append(str(l))

	var stories = data.get("unlocked_stories", [])
	GameManager.unlocked_stories.clear()
	for s in stories:
		GameManager.unlocked_stories.append(str(s))

func delete_save() -> void:
	if FileAccess.file_exists(SAVE_PATH):
		DirAccess.remove_absolute(SAVE_PATH)
		print("Save file deleted")

	# Reset GameManager state
	GameManager.current_world = 1
	GameManager.puzzles_solved = 0
	GameManager.unlocked_worlds = [1]
	GameManager.completed_levels = []
	GameManager.unlocked_stories = []

func has_save() -> bool:
	return FileAccess.file_exists(SAVE_PATH)
