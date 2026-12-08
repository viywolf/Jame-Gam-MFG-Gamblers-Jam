extends Sprite2D


func _on_close_button_pressed() -> void:
	self.hide()
	


func _on_name_line_edit_text_changed(new_text: String) -> void:
	PlayerInfo.player_name = new_text
