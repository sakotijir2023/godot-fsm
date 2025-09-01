extends State
@export var speed := 200.0

func enter(prev: State) -> void:
	var anim: AnimatedSprite2D = actor.get_node("AnimatedSprite2D")
	if anim:
		anim.play("run")

func physics_update(delta: float) -> void:
	var dir := Input.get_action_strength("move_right") - Input.get_action_strength("move_left")

	if absf(dir) < 0.01:
		goto(&"Idle")
		return

	if actor is CharacterBody2D:
		actor.velocity.x = dir * speed
		actor.move_and_slide()

	var anim: AnimatedSprite2D = actor.get_node("AnimatedSprite2D")
	if anim:
		anim.flip_h = dir < 0
