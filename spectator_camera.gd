extends Camera3D

@export var speed: float = 4.0
@export_range(0.0, 1.0) var sensitivity = 0.005
@export var tilt_limit = deg_to_rad(90)

var velocity: Vector3


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _unhandled_input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("quit"):
		get_tree().quit()

	if event is InputEventMouseMotion:
		var camera_dir = Vector2(event.relative.x, event.relative.y)
		rotation.x += -camera_dir.y * sensitivity
		rotation.x = clampf(rotation.x, -tilt_limit, tilt_limit)
		rotation.y += -camera_dir.x * sensitivity


func _physics_process(delta: float) -> void:
	var up_down = Input.get_axis("down", "up")
	var input_dir = Input.get_vector("left", "right", "forward", "back")
	var direction = Vector3(input_dir.x, 0.0, input_dir.y).normalized()
	direction = direction.rotated(Vector3.UP, rotation.y)

	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)

	velocity.y = up_down * speed

	position += velocity * delta
