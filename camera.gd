class_name Camera extends Node2D

@export var target: Node2D:
	set(value):
		target = value
		_update_process_priority()

@export var speed: float = 10
@export var offset: Vector2 = Vector2.ZERO
@export var rigid_follow: bool = false

var viewport: SubViewport
var texture_rect: TextureRect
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
	texture_rect = viewport.get_parent().get_node("TextureRect")
	_update_process_priority()

func _process(delta: float) -> void:
	actual_camera_position = lerp(actual_camera_position, target.global_position, 1 - exp(-speed * delta))
	camera_position = actual_camera_position.round()
	(texture_rect.material as ShaderMaterial).set_shader_parameter("subpixel_offset", camera_position - actual_camera_position)
