extends Node2D

@export var ship_speed: float = 320.0
@export var landing_zone_center: Vector2 = Vector2(576, 520)
@export var landing_zone_radius: float = 260.0

@onready var orbit_ship: Node2D = $OrbitShip
@onready var title_label: Label = $UI/TitleLabel
@onready var landing_prompt_label: Label = $UI/LandingPromptLabel
@onready var navigation_menu: Control = $UI/NavigationMenu
@onready var navigation_status_label: Label = $UI/NavigationMenu/StatusLabel

var ship_near_planet := false


func _ready() -> void:
	_update_orbit_title()
	landing_prompt_label.hide()
	navigation_menu.hide()
	_update_landing_prompt()


func _physics_process(delta: float) -> void:
	var direction := Vector2.ZERO

	if not navigation_menu.visible:
		if Input.is_key_pressed(KEY_A):
			direction.x -= 1.0
		if Input.is_key_pressed(KEY_D):
			direction.x += 1.0
		if Input.is_key_pressed(KEY_W):
			direction.y -= 1.0
		if Input.is_key_pressed(KEY_S):
			direction.y += 1.0

		orbit_ship.position += direction.normalized() * ship_speed * delta

	_update_landing_prompt()


func _unhandled_input(event: InputEvent) -> void:
	if not (event is InputEventKey):
		return

	var key_event := event as InputEventKey

	if not key_event.pressed or key_event.echo:
		return

	if key_event.keycode == KEY_M:
		_toggle_navigation_menu()
		return

	if navigation_menu.visible:
		if key_event.keycode == KEY_1:
			_select_destination(GameState.PLANET_INITIAL)
		elif key_event.keycode == KEY_2:
			_select_destination(GameState.PLANET_ALPHA)
		elif key_event.keycode == KEY_ESCAPE:
			navigation_menu.hide()
		return

	if key_event.keycode == KEY_E and ship_near_planet:
		get_tree().change_scene_to_file(GameState.PLANET_SCENE_PATH)
	elif key_event.keycode == KEY_ESCAPE:
		GameState.request_house_return_from_orbit()
		get_tree().change_scene_to_file(GameState.HOUSE_SCENE_PATH)


func _update_landing_prompt() -> void:
	var can_land := GameState.current_orbit_planet == GameState.PLANET_ALPHA
	ship_near_planet = can_land and orbit_ship.position.distance_to(landing_zone_center) <= landing_zone_radius
	landing_prompt_label.visible = ship_near_planet and not navigation_menu.visible


func _update_orbit_title() -> void:
	title_label.text = "Órbita: %s" % GameState.current_orbit_planet


func _toggle_navigation_menu() -> void:
	navigation_status_label.text = "Destino atual: %s" % GameState.current_orbit_planet
	navigation_menu.visible = not navigation_menu.visible
	landing_prompt_label.hide()


func _select_destination(destination: String) -> void:
	if destination == GameState.current_orbit_planet:
		navigation_menu.hide()
		return

	GameState.request_hyperspace_to(destination)
	get_tree().change_scene_to_file(GameState.HYPERSPACE_SCENE_PATH)
