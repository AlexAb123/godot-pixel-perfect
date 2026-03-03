extends Node2D
class_name Interpolator

var _target: Node2D
var _last: Transform2D = Transform2D.IDENTITY
var _current: Transform2D = Transform2D.IDENTITY

func get_global_transform_interpolated() -> Transform2D:
	return _last.interpolate_with(_current, Engine.get_physics_interpolation_fraction())

func _ready() -> void:
	_target = get_parent()
	_current = _target.global_transform
	_last = _current
	#top_level = true
	physics_interpolation_mode = Node.PHYSICS_INTERPOLATION_MODE_OFF
	global_transform = _current

func _physics_process(_delta: float) -> void:
	_last = _current
	_current = _target.global_transform

func _process(_delta: float) -> void:
	global_transform = get_global_transform_interpolated()

func _notification(what: int) -> void:
	if what == NOTIFICATION_RESET_PHYSICS_INTERPOLATION:
		if is_instance_valid(_target):
			_current = _target.global_transform
			_last = _current
