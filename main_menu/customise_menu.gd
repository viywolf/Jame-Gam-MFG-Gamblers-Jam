extends Sprite2D

var all_accessories: Array[String] = [
	"",
	"res://assets/accessories_Layer Comp 1.png",
	"res://assets/accessories_Layer Comp 2.png",
	"res://assets/accessories_Layer Comp 3.png",
	"res://assets/accessories_Layer Comp 4.png",
	"res://assets/accessories_Layer Comp 5.png",
	"res://assets/accessories_Layer Comp 6.png",
	"res://assets/accessories_Layer Comp 7.png",
	"res://assets/accessories_Layer Comp 8.png",
	"res://assets/accessories_Layer Comp 9.png",
	"res://assets/accessories_Layer Comp 10.png",
]

var acc_index: int = 0


var mouse_in_colour: Array[bool]

var mouse_in_arrow: Array[bool] = [false, false]

func _ready() -> void:
	mouse_in_colour.resize(PlayerInfo.colours.size())
	mouse_in_colour.fill(false)
	
	for i in range($ColourAreas.get_child_count()):
		var child: Area2D = $ColourAreas.get_child(i)
		child.mouse_entered.connect(update_mouse_in_area.bind(true, i))
		child.mouse_exited.connect(update_mouse_in_area.bind(false, i))
		
	$ArrowAreas/LeftArea.mouse_entered.connect(update_mouse_in_arrow.bind(true, 0))
	$ArrowAreas/LeftArea.mouse_exited.connect(update_mouse_in_arrow.bind(false, 0))
	$ArrowAreas/RightArea.mouse_entered.connect(update_mouse_in_arrow.bind(true, 1))
	$ArrowAreas/RightArea.mouse_exited.connect(update_mouse_in_arrow.bind(false, 1))


func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("click"):
		for i in range(mouse_in_colour.size()):
			if mouse_in_colour[i] == true:
				PlayerInfo.colour = PlayerInfo.colours[i]
				
		# Left
		if mouse_in_arrow[0] == true:
			acc_index -= 1
			if acc_index < 0:
				acc_index = 10
				
		# Right
		if mouse_in_arrow[1] == true:
			acc_index += 1
			if acc_index > 10:
				acc_index = 0
				
	var new_style: StyleBoxFlat = $PlayerPreview.get_theme_stylebox("panel")
	new_style.bg_color = PlayerInfo.colour
	$PlayerPreview.add_theme_stylebox_override("panel", new_style)
	
	var acc_path: String = all_accessories[acc_index]
	PlayerInfo.accessory = acc_path
	if acc_path == "":
		$Accessory.texture = null
	else:
		$Accessory.texture = load(acc_path)


func _on_close_button_pressed() -> void:
	self.hide()
	


func _on_name_line_edit_text_changed(new_text: String) -> void:
	PlayerInfo.player_name = new_text


func update_mouse_in_area(is_in_area: bool, index: int) -> void:
	mouse_in_colour[index] = is_in_area


func update_mouse_in_arrow(is_in_area: bool, index: int) -> void:
	mouse_in_arrow[index] = is_in_area
