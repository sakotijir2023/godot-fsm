class_name StateMachine
extends Node

@export var initial_state: StringName
var states: Dictionary = {}   # name -> State
var current: State

func _ready() -> void:
	for child in get_children():
		if child is State:
			states[child.name] = child
			child.requested_transition.connect(_on_state_requested_transition)
			_enable_state(child, false)

	if initial_state != StringName() and states.has(initial_state):
		_switch_to(initial_state)
	else:
		push_warning("StateMachine: initial_state not set or not found.")

func _unhandled_input(event: InputEvent) -> void:
	if current:
		current.handle_input(event)

func _process(delta: float) -> void:
	if current:
		current.update(delta)

func _physics_process(delta: float) -> void:
	if current:
		current.physics_update(delta)

func _on_state_requested_transition(target: StringName) -> void:
	if target != StringName() and states.has(target):
		_switch_to(target)
	else:
		push_warning("StateMachine: requested unknown state '%s'." % [target])

func _switch_to(name: StringName) -> void:
	var next: State = states[name]
	if current == next:
		return
	var prev := current
	if current:
		current.exit(next)
		_enable_state(current, false)

	current = next
	_enable_state(current, true)
	current.enter(prev)

func _enable_state(s: State, enabled: bool) -> void:
	s.set_process(enabled)
	s.set_physics_process(enabled)
