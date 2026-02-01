extends Control
## Main Menu script

@onready var continue_button: Button = $VBoxContainer/ContinueButton

func _ready() -> void:
	# Show/hide continue button based on save existence
	continue_button.visible = SaveSystem.has_save()

	# Animate title entrance
	var title = $VBoxContainer/Title
	title.modulate.a = 0
	var tween = create_tween()
	tween.tween_property(title, "modulate:a", 1.0, 0.5)

func _on_play_pressed() -> void:
	# Start new game
	if SaveSystem.has_save():
		# Could show confirmation dialog here
		pass
	GameManager.go_to_level_select()

func _on_continue_pressed() -> void:
	# Continue from saved progress
	GameManager.go_to_level_select()

func _on_settings_pressed() -> void:
	# TODO: Open settings menu
	print("Settings pressed - TODO")

func _on_quit_pressed() -> void:
	get_tree().quit()
