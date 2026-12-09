extends CharacterBody2D

const SPEED = 200.0
const JUMP_VELOCITY = -300.0

const COYOTE_TIMER: float = 0.2
var coyote_time: float = COYOTE_TIMER

var jumps_left: int = 1


func _process(delta: float) -> void:
	do_player_customisation()
	

func _physics_process(delta: float) -> void:
	if self.global_position.y > 850:
		reset_player_pos()
	
	if not is_on_floor():
		velocity += Vector2(0, 1000) * delta
		coyote_time -= delta
	else:
		coyote_time = COYOTE_TIMER
		jumps_left = 1

	if Input.is_action_just_pressed("jump") and (is_on_floor() or coyote_time > 0) and jumps_left > 0:
		velocity.y = JUMP_VELOCITY
	
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()


func reset_player_pos() -> void:
	self.global_position = get_viewport().get_camera_2d().global_position - Vector2(450, 50)


func do_player_customisation() -> void:
	var new_style: StyleBoxFlat = $Panel.get_theme_stylebox("panel")
	new_style.bg_color = PlayerInfo.colour
	$Panel.add_theme_stylebox_override("panel", new_style)
	$Nametag.text = PlayerInfo.player_name
	if PlayerInfo.player_name == "":
		$Nametag.hide()
	else:
		$Nametag.show()
		
	if PlayerInfo.accessory != "":
		$Accessory.texture = load(PlayerInfo.accessory)
	else:
		$Accessory.texture = null
