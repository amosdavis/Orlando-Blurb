extends Control
## Level Select screen

@onready var world_tabs: TabContainer = $MarginContainer/VBoxContainer/WorldTabs
@onready var progress_label: Label = $MarginContainer/VBoxContainer/Header/Progress

const LEVELS_PER_WORLD = 10

func _ready() -> void:
	update_progress()
	populate_levels()

func update_progress() -> void:
	var percentage = GameManager.get_progress_percentage()
	progress_label.text = "%d%%" % int(percentage)

func populate_levels() -> void:
	# Populate each world with level buttons
	for world_idx in range(world_tabs.get_tab_count()):
		var grid = world_tabs.get_child(world_idx) as GridContainer
		var world_num = world_idx + 1

		# Clear existing buttons
		for child in grid.get_children():
			child.queue_free()

		# Add level buttons
		for level_num in range(1, LEVELS_PER_WORLD + 1):
			var level_id = "world%d_level%d" % [world_num, level_num]
			var btn = create_level_button(level_id, level_num, world_num)
			grid.add_child(btn)

func create_level_button(level_id: String, level_num: int, world_num: int) -> Button:
	var btn = Button.new()
	btn.custom_minimum_size = Vector2(80, 80)
	btn.text = str(level_num)

	# Check if level is completed
	if GameManager.is_level_completed(level_id):
		btn.text += "\n*"
		btn.add_theme_color_override("font_color", Color(0.5, 1.0, 0.5))

	# Check if world is unlocked
	var is_unlocked = world_num in GameManager.unlocked_worlds

	# First level of each world is always playable if world is unlocked
	# Other levels require previous level to be completed
	var is_playable = is_unlocked
	if level_num > 1:
		var prev_level_id = "world%d_level%d" % [world_num, level_num - 1]
		is_playable = is_unlocked and GameManager.is_level_completed(prev_level_id)

	btn.disabled = not is_playable
	if not is_playable:
		btn.modulate = Color(0.5, 0.5, 0.5, 0.7)

	btn.pressed.connect(_on_level_selected.bind(level_id))

	return btn

func _on_level_selected(level_id: String) -> void:
	GameManager.start_level(level_id)

func _on_back_pressed() -> void:
	GameManager.return_to_menu()
