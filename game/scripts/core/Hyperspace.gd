extends Node2D

@export var travel_duration: float = 5.0
@export var line_speed: float = 720.0

@onready var speed_lines: Node2D = $SpeedLines


func _ready() -> void:
	_finish_travel_after_delay()


func _process(delta: float) -> void:
	for line in speed_lines.get_children():
		if not (line is Node2D):
			continue

		line.position.y += line_speed * delta

		if line.position.y > 820.0:
			line.position.y = -180.0


func _finish_travel_after_delay() -> void:
	await get_tree().create_timer(travel_duration).timeout
	GameState.complete_hyperspace_travel()
	get_tree().change_scene_to_file(GameState.ORBIT_SCENE_PATH)
