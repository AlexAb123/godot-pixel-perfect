class_name Camera extends Node2D

@export var target: Node2D:
	set(value):
		target = value
		_update_process_priority()

@export var speed: float = 10
@export var offset: Vector2 = Vector2.ZERO
@export var rigid_follow: bool = false

var viewport: SubViewport
var window_scale: int
var actual_camera_position: Vector2

var camera_position: Vector2 = Vector2.ZERO:
	set(value):
		viewport.canvas_transform.origin = -(value + offset) + (viewport.size * 0.5)
	get():
		return -viewport.canvas_transform.origin + (viewport.size * 0.5)

func _update_process_priority() -> void:
	process_priority = target.process_priority + 1
	process_physics_priority = target.process_physics_priority + 1

func _ready() -> void:
	viewport = get_viewport()
	_update_process_priority()

func _process(delta: float) -> void:
	camera_position = lerp(camera_position, target.global_position, 1 - exp(-speed * delta))
