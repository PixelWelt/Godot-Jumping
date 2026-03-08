extends CharacterBody2D

@export var line_2d: Line2D
var max_points = 300
var time_step = 0.01

@export_group("Movement")
@export var movement_speed = 500

@export_group("Jumping")
@export var jump_height: float
@export var jump_time_to_peak: float
@export var jump_time_to_descent: float


func get_custom_gravity() -> float:
	if velocity.y > 0:
		return (2.0 * jump_height) / (jump_time_to_descent**2)
	else:
		return (2.0 * jump_height) / (jump_time_to_peak**2)

	
func jump():
	if is_on_floor():
		var jump_velocity = ((2.0 * jump_height) / jump_time_to_peak) * -1.0
		velocity.y = jump_velocity
		line_2d.clear_points()

func _physics_process(delta: float) -> void:
	velocity.y += get_custom_gravity() * delta
	if not is_on_floor():
		line_2d.add_point(position)
	
	if Input.is_action_just_pressed(" jump"):
		jump()
	
	var direction = Input.get_axis("left","right") 
	if direction:
		velocity.x = direction * movement_speed
		if direction > 0:
			$Sprite2D.flip_h = false
		if direction < 0:
			$Sprite2D.flip_h = true
	else:
		velocity.x = move_toward(velocity.x, 0, movement_speed)
	
	move_and_slide()
