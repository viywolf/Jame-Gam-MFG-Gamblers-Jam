extends Sprite2D

var mouse_in_colour: Array[bool]


func _ready() -> void:
	mouse_in_colour.resize(PlayerInfo.colours.size())
	mouse_in_colour.fill(false)
	
	for i in range($ColourAreas.get_child_count()):
		var child: Area2D = $ColourAreas.get_child(i)
		child.mouse_entered.connect(update_mouse_in_area.bind(true, i))
		child.mouse_exited.connect(update_mouse_in_area.bind(false, i))


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("click"):
		for i in range(mouse_in_colour.size()):
			if mouse_in_colour[i] == true:
				PlayerInfo.colour = PlayerInfo.colours[i]
				
	var new_style: StyleBoxFlat = $PlayerPreview.get_theme_stylebox("panel")
	new_style.bg_color = PlayerInfo.colour
	$PlayerPreview.add_theme_stylebox_override("panel", new_style)


func _on_close_button_pressed() -> void:
	self.hide()
	


func _on_name_line_edit_text_changed(new_text: String) -> void:
	PlayerInfo.player_name = new_text


func update_mouse_in_area(is_in_area: bool, index: int) -> void:
	mouse_in_colour[index] = is_in_area
