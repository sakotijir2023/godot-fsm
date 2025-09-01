extends State

func enter(prev: State) -> void:
	# print("Entered Idle")
	var anim: AnimatedSprite2D = actor.get_node("AnimatedSprite2D")
	if anim:
		anim.play("idle")

func update(delta: float) -> void:
	if Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right"):
		goto(&"Run")
