extends Node2D

@onready var interaction_area: Area2D = $InteractionArea
@onready var prompt_label: Label = $InteractionUI/PromptLabel

var tracked_player: CharacterBody2D = null
var player_in_range := false


func _ready() -> void:
	prompt_label.hide()
	interaction_area.body_entered.connect(_on_body_entered)
	interaction_area.body_exited.connect(_on_body_exited)


func _unhandled_input(event: InputEvent) -> void:
	if not (event is InputEventKey):
		return

	var key_event := event as InputEventKey

	if not key_event.pressed or key_event.echo:
		return

	if key_event.keycode == KEY_E and player_in_range:
		_enter_ship()


func _on_body_entered(body: Node2D) -> void:
	if body.name != "Player" or not (body is CharacterBody2D):
		return

	tracked_player = body as CharacterBody2D
	player_in_range = true

	prompt_label.show()


func _on_body_exited(body: Node2D) -> void:
	if body != tracked_player:
		return

	player_in_range = false
	tracked_player = null
	prompt_label.hide()


func _enter_ship() -> void:
	if tracked_player == null:
		return

	player_in_range = false
	prompt_label.hide()
	tracked_player.velocity = Vector2.ZERO
	get_tree().change_scene_to_file(GameState.ORBIT_SCENE_PATH)
