class_name State
extends Node

signal requested_transition(target_state_name: StringName)

@export var actor_path: NodePath
var actor: Node

func _ready() -> void:
	if actor_path != NodePath():
		actor = get_node(actor_path)

func enter(prev_state: State) -> void: pass
func exit(next_state: State) -> void: pass
func handle_input(event: InputEvent) -> void: pass
func update(delta: float) -> void: pass
func physics_update(delta: float) -> void: pass

func goto(target: StringName) -> void:
	requested_transition.emit(target)
