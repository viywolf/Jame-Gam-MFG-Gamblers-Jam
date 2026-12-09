extends Node2D

var mouse_in_start: bool
var mouse_in_customise: bool


func _process(_delta: float) -> void:
	if mouse_in_start and Input.is_action_just_pressed("click") and $CustomiseMenu.visible == false:
		get_tree().change_scene_to_file("res://level/level.tscn")
	if mouse_in_customise and Input.is_action_just_pressed("click"):
		$CustomiseMenu.show()
	if PlayerInfo.music_on != $AudioStreamPlayer.playing:
		$AudioStreamPlayer.playing = PlayerInfo.music_on


func _on_customise_area_mouse_entered() -> void:
	mouse_in_customise = true
	$CustomisationButton.texture = load("res://assets/customize button pressed.png")


func _on_customise_area_mouse_exited() -> void:
	mouse_in_customise = false
	$CustomisationButton.texture = load("res://assets/customize button.png")


func _on_start_area_mouse_entered() -> void:
	mouse_in_start = true
	$StartButton.texture = load("res://assets/start button pressed.png")


func _on_start_area_mouse_exited() -> void:
	mouse_in_start = false
	$StartButton.texture = load("res://assets/start button.png")
	


func _on_accessible_check_box_toggled(toggled_on: bool) -> void:
	PlayerInfo.accessible_mode = toggled_on


func _on_volume_check_box_toggled(toggled_on: bool) -> void:
	PlayerInfo.music_on = toggled_on
