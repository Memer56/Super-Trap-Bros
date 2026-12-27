extends CharacterBody2D

@export_subgroup("Stats")
@export var speed : float = 340
@export var acceleration : float = 520
@export var friction : float = 40
@export var air_speed : float = 290
@export var air_acceleration : float = 400

var gravity : float = 700
var state

enum {
	IDLE,
	MOVE
}

func _ready() -> void:
	state = IDLE

func _physics_process(delta: float) -> void:
	var direction = Input.get_axis("Left", "Right")
	
	match state:
		IDLE:
			idle(direction)
		MOVE:
			move(direction)
	
	jump()
	apply_gravity(delta)
	move_and_slide()

func idle(direction):
	velocity.x = move_toward(velocity.x, 0.0, friction)
	
	if direction:
		state = MOVE

func move(direction):
	if direction and is_on_floor():
		velocity.x = move_toward(velocity.x, direction * speed, acceleration)
	elif direction and !is_on_floor():
		velocity.x = move_toward(velocity.x, direction * air_speed, air_acceleration)
	else:
		state = IDLE

func jump():
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y -= 300

func apply_gravity(delta):
	if !is_on_floor():
		velocity.y += gravity * delta
