extends Node

@export var initial_scene_path: String = "res://ui/menus/main_menu.tscn"
@onready var scene_container: Node = $CurrentScene
var scene_stack: Array[Node] = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	push_scene(initial_scene_path)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

# Adds a new scene on top of the stack
func push_scene(scene_path: String, hide_previous: bool = true) -> void:
	# Disable and hide previous scene
	if not scene_stack.is_empty():
		var top = scene_stack.back()
		top.process_mode = Node.PROCESS_MODE_DISABLED
		if hide_previous and "visible" in top:
			top.visible = false

	var new_scene = load(scene_path).instantiate()
	scene_container.add_child(new_scene)
	scene_stack.append(new_scene)
	

# Removes the top scene and resumes the one beneath it
func pop_scene() -> void:
	if scene_stack.size() <= 1:
		return # Prevent popping the base scene

	var popped = scene_stack.pop_back()
	popped.queue_free()

	var previous = scene_stack.back()
	previous.process_mode = Node.PROCESS_MODE_INHERIT
	if "visible" in previous:
		previous.visible = true


# Clears the entire stack and starts fresh (e.g., returning to Main Menu from Game)
func replace_all(scene_path: String) -> void:
	for scene in scene_stack:
		scene.queue_free()
	scene_stack.clear()
	push_scene(scene_path)
