extends CharacterBody2D

@export var speed: int = 240

func _physics_process(_delta: float) -> void:
	velocity.x = Input.get_axis("ui_left", "ui_right") * speed
	print(velocity)
	move_and_slide()
