
extends Camera3D

@export var follow_speed: float = 5.0
@export var camera_offset: Vector3 = Vector3(0, 5, 9)

@onready var car = get_parent().get_node("Car")

func _process(delta: float) -> void:
    if car == null:
        return

    var target_position = car.global_position + camera_offset

    global_position = global_position.lerp(
        target_position,
        clamp(follow_speed * delta, 0.0, 1.0)
    )

    look_at(car.global_position + Vector3(0, 1, 0))
