
extends CharacterBody2D

# =========================
# PLAYER SETTINGS
# =========================
@export_group("Movement")
@export var speed: float = 200.0
@export var jump_power: float = 400.0
@export var gravity: float = 980.0

# =========================
# CAMERA SETTINGS
# =========================
@export_group("Camera")
@export var camera_smoothing: float = 5.0
@export var look_ahead_distance: float = 80.0
@export var look_ahead_smoothing: float = 4.0
@export var camera_vertical_offset: float = 0.0

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var camera: Camera2D = $Camera2D

var facing_direction: float = 0.0


func _ready():
	camera.position_smoothing_enabled = true
	camera.position_smoothing_speed = camera_smoothing
	camera.offset.y = camera_vertical_offset


func _physics_process(delta):

	# Gravity
	if not is_on_floor():
		velocity.y += gravity * delta

	# Movement
	var direction = Input.get_axis("move_left", "move_right")

	velocity.x = direction * speed

	# Facing direction
	if direction != 0:
		facing_direction = direction
		animated_sprite.flip_h = direction < 0

	# Animations
	if Input.is_action_pressed("crouch"):
		animated_sprite.play("crouch")
	elif direction != 0:
		animated_sprite.play("run")
	else:
		animated_sprite.play("idle")

	# Jump
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = -jump_power

	# Camera Look Ahead
	var target_offset = facing_direction * look_ahead_distance

	camera.offset.x = lerp(
		camera.offset.x,
		target_offset,
		1.0 - exp(-look_ahead_smoothing * delta)
	)

	move_and_slide()
