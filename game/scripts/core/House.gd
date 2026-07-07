extends Node2D

const SHIP_RETURN_OFFSET := Vector2(130, 120)

@onready var player: CharacterBody2D = $Player
@onready var ship: Node2D = $Hangar/Ship


func _ready() -> void:
	if GameState.consume_house_return_from_orbit():
		player.global_position = ship.global_position + SHIP_RETURN_OFFSET
