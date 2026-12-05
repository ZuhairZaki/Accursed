extends CharacterBody2D

const SPEED = 120.0
const JUMP_VELOCITY = -320.0
const GRAVITY = 900.0

# Coyote time: lets the player jump briefly after walking off a ledge
const COYOTE_TIME = 0.1
var coyote_timer := 0.0

# Jump buffer: if the player presses jump just before landing, it still fires
const JUMP_BUFFER_TIME = 0.1
var jump_buffer_timer := 0.0

func _physics_process(delta: float) -> void:
	# Gravity
	if not is_on_floor():
		velocity.y += GRAVITY * delta
		coyote_timer -= delta
	else:
		coyote_timer = COYOTE_TIME

	# Jump buffer countdown
	if jump_buffer_timer > 0:
		jump_buffer_timer -= delta

	# Jump input — store in buffer
	if Input.is_action_just_pressed("ui_accept"):
		jump_buffer_timer = JUMP_BUFFER_TIME

	# Consume jump buffer if we can jump
	if jump_buffer_timer > 0 and coyote_timer > 0:
		velocity.y = JUMP_VELOCITY
		coyote_timer = 0.0
		jump_buffer_timer = 0.0

	# Horizontal movement
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction != 0:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED * 0.2)

	move_and_slide()
