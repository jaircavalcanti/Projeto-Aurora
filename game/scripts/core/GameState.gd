extends Node

const PLANET_INITIAL := "Planeta Inicial"
const PLANET_ALPHA := "Planeta Alpha"

const HOUSE_SCENE_PATH := "res://game/scenes/house/House.tscn"
const ORBIT_SCENE_PATH := "res://game/scenes/orbit/Orbit.tscn"
const PLANET_SCENE_PATH := "res://game/scenes/planet/Planet.tscn"
const HYPERSPACE_SCENE_PATH := "res://game/scenes/navigation/Hyperspace.tscn"

var should_spawn_next_to_ship := false
var current_orbit_planet := PLANET_INITIAL
var hyperspace_destination := ""


func request_house_return_from_orbit() -> void:
	should_spawn_next_to_ship = true
	current_orbit_planet = PLANET_INITIAL


func consume_house_return_from_orbit() -> bool:
	var should_return := should_spawn_next_to_ship
	should_spawn_next_to_ship = false
	return should_return


func request_hyperspace_to(destination: String) -> void:
	hyperspace_destination = destination


func complete_hyperspace_travel() -> void:
	if not hyperspace_destination.is_empty():
		current_orbit_planet = hyperspace_destination
		hyperspace_destination = ""
