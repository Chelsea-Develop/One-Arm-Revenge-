
extends CharacterBody2D

@export var speed = 200
@export var jump_power = 400

var gravity = 980

@onready var animated_sprite = $AnimatedSprite2D

func _physics_process(delta):

	if not is_on_floor():
		velocity.y += gravity * delta

	var direction = Input.get_axis("move_left", "move_right")

	velocity.x = direction * speed

	# تغییر جهت نگاه
	if direction < 0:
		animated_sprite.flip_h = true
	elif direction > 0:
		animated_sprite.flip_h = false

	# انیمیشن‌ها
	if Input.is_action_pressed("crouch"):
		animated_sprite.play("crouch")
	elif direction != 0:
		animated_sprite.play("run")
	else:
		animated_sprite.play("idle")

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = -jump_power

	move_and_slide()
