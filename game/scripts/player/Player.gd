extends CharacterBody2D

@export var speed: float = 220.0

@onready var camera: Camera2D = $Camera2D


func _ready() -> void:
	camera.make_current()


func _physics_process(_delta: float) -> void:
	var input_direction := Vector2.ZERO

	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
		input_direction.x -= 1.0
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
		input_direction.x += 1.0
	if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP):
		input_direction.y -= 1.0
	if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN):
		input_direction.y += 1.0

	velocity = input_direction.normalized() * speed
	move_and_slide()
