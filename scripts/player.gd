extends CharacterBody2D


@export var walk_speed: float = 120.0
@export var run_speed: float = 200.0

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

var last_direction: Vector2 = Vector2.DOWN



func _physics_process(_delta: float) -> void:
	var direction := Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
		"move_down"
	)

	var is_running := Input.is_action_pressed("run")

	if direction == Vector2.ZERO:
		velocity = Vector2.ZERO
		play_idle_animation()
	else:
		last_direction = direction

		if is_running:
			velocity = direction * run_speed
			play_run_animation(direction)
		else:
			velocity = direction * walk_speed
			play_walk_animation(direction)

	move_and_slide()



func play_walk_animation(direction: Vector2) -> void:
	animated_sprite.play("walk_" + get_direction_name(direction))


func play_idle_animation() -> void:
	animated_sprite.play("idle_" + get_direction_name(last_direction))

func play_run_animation(direction: Vector2) -> void:
	animated_sprite.play("run_" + get_direction_name(direction))


func get_direction_name(direction: Vector2) -> String:
	if direction.x > 0.0 and direction.y < 0.0:
		return "north_east"

	if direction.x < 0.0 and direction.y < 0.0:
		return "north_west"

	if direction.x > 0.0 and direction.y > 0.0:
		return "south_east"

	if direction.x < 0.0 and direction.y > 0.0:
		return "south_west"

	if direction.x > 0.0:
		return "east"

	if direction.x < 0.0:
		return "west"

	if direction.y < 0.0:
		return "north"

	return "south"
