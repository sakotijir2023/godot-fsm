FSM (Godot 4.4)

Lightweight, reusable finite state machine for Godot 4.4.
Drop it into any project, enable it as a plugin, and write game-specific states that extend a common State base class.

Folder layout
addons/
  fsm/
	plugin.cfg
	plugin.gd
	src/
	  State.gd
	  StateMachine.gd
demo/                 # (optional) minimal project to try it out

Requirements

Godot 4.4

GDScript 2.0

Install

Option A — Copy
Copy addons/fsm into your project.

Option B — Git submodule (recommended)

# From your game project folder:
git submodule add https://github.com/<you>/godot-fsm.git addons/fsm

Enable the plugin

Open your project → Project → Project Settings… → Plugins → set FSM to Enabled.

Quick start

Create (or open) a scene (e.g., Player as a CharacterBody2D).

Add a Node as a child and attach addons/fsm/src/StateMachine.gd. Rename it to StateMachine.

Under StateMachine, add child nodes for each state (e.g., Idle, Run).

Attach new scripts to those child nodes that extend State (don’t attach State.gd directly).

In the Inspector:

Set StateMachine.initial_state to the name of your starting state (e.g., Idle).

On each state node, set actor_path to the node your state controls (e.g., your Player root).

Define any input actions you need (e.g., move_left, move_right) under Project → Project Settings… → Input Map.

Example states

Idle.gd

extends State

func enter(prev: State) -> void:
	# e.g. play idle animation
	var anim := actor.get_node_or_null("AnimatedSprite2D")
	if anim: anim.play("idle")

func update(delta: float) -> void:
	if Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right"):
		goto(&"Run")


Run.gd

extends State
@export var speed := 200.0

func enter(prev: State) -> void:
	var anim := actor.get_node_or_null("AnimatedSprite2D")
	if anim: anim.play("run")

func physics_update(delta: float) -> void:
	var dir := Input.get_action_strength("move_right") - Input.get_action_strength("move_left")

	if absf(dir) < 0.01:
		goto(&"Idle")
		return

	if actor is CharacterBody2D:
		actor.velocity.x = dir * speed
		actor.move_and_slide()

	var sprite := actor.get_node_or_null("AnimatedSprite2D")
	if sprite: sprite.flip_h = dir < 0

API
State.gd (base class)

Extends: Node
Exported:

actor_path: NodePath — the node this state controls (set in Inspector).

Signals:

requested_transition(target_state_name: StringName) — call goto(&"SomeState") to request a transition.

Methods to override:

enter(prev: State) -> void — runs when the state becomes active.

exit(next: State) -> void — runs before switching away.

handle_input(event: InputEvent) -> void — input hook (optional).

update(delta: float) -> void — per-frame logic.

physics_update(delta: float) -> void — physics-step logic.

Helper:

goto(target: StringName) -> void — request a transition by name (must match a sibling state node’s name).

StateMachine.gd

Extends: Node
Exported:

initial_state: StringName — name of the state to start in.

Runtime fields:

current: State — the active state.

Collects direct child nodes that are instances of State into an internal dictionary.

Behavior:

On _ready(), finds child states, disables their processing, and switches to initial_state.

Forwards _unhandled_input, _process, and _physics_process to the current state’s handle_input, update, and physics_update.

Switching states calls exit(next) on the old state, enables the new one, and calls enter(prev).

Animations

Use either AnimatedSprite2D or AnimationPlayer under your actor node.

AnimatedSprite2D

var anim: AnimatedSprite2D = actor.get_node("AnimatedSprite2D")
anim.play("idle")  # or "run"


AnimationPlayer

var ap: AnimationPlayer = actor.get_node("AnimationPlayer")
ap.play("idle")  # or "run"


Tip: To avoid hardcoding node names, you can add an exported anim_node_path to State.gd and fetch it via get_node_or_null(anim_node_path).

Troubleshooting

Plugin not visible: ensure files are exactly at addons/fsm/plugin.cfg and addons/fsm/plugin.gd, and plugin.gd has @tool and extends EditorPlugin.

No transitions: state node names must match the strings you pass to goto(&"Name"). Also set initial_state.

States can’t find the player/animations: set each state’s actor_path to your actor node; verify the animation node name or exported path.

No movement: confirm your actor type (CharacterBody2D) and input actions in the Input Map.

Versioning

Use semantic tags (e.g., v0.1.0, v0.2.0). Pin game projects to a specific tag if needed.

License

MIT
