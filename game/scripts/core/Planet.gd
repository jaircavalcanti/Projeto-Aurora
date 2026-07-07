extends Node2D

@export var takeoff_radius: float = 190.0

@onready var ship_area: Area2D = $ParkedShip/TakeoffArea
@onready var parked_ship: Node2D = $ParkedShip
@onready var player: CharacterBody2D = $Player
@onready var prompt_label: Label = $UI/PromptLabel

var player_near_ship := false


func _ready() -> void:
	prompt_label.hide()
	ship_area.body_entered.connect(_on_ship_area_body_entered)
	ship_area.body_exited.connect(_on_ship_area_body_exited)


func _physics_process(_delta: float) -> void:
	player_near_ship = player.global_position.distance_to(parked_ship.global_position) <= takeoff_radius
	prompt_label.visible = player_near_ship


func _unhandled_input(event: InputEvent) -> void:
	if not (event is InputEventKey):
		return

	var key_event := event as InputEventKey

	if not key_event.pressed or key_event.echo:
		return

	if key_event.keycode == KEY_E and player_near_ship:
		get_tree().change_scene_to_file(GameState.ORBIT_SCENE_PATH)


func _on_ship_area_body_entered(body: Node2D) -> void:
	if body.name != "Player" or not (body is CharacterBody2D):
		return

	player_near_ship = true
	prompt_label.show()


func _on_ship_area_body_exited(body: Node2D) -> void:
	if body.name != "Player":
		return

	player_near_ship = false
	prompt_label.hide()
