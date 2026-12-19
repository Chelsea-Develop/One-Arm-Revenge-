extends CharacterBody2D

@export var speed = 200
@export var jump_power = 400
var gravity = 980

func _physics_process(delta):

	if not is_on_floor():
		velocity.y += gravity * delta

	var direction = Input.get_axis("move_left", "move_right")

	velocity.x = direction * speed

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = -jump_power

	move_and_slide()
