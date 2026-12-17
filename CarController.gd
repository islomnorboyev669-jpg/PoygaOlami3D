
extends CharacterBody3D

@export var acceleration: float = 18.0
@export var max_speed: float = 35.0
@export var brake_power: float = 25.0
@export var steering_speed: float = 1.8

var speed: float = 0.0

func _physics_process(delta: float) -> void:
    var gas = Input.get_action_strength("accelerate")
    var brake = Input.get_action_strength("brake")
    var steering = Input.get_axis("steer_left", "steer_right")

    speed += gas * acceleration * delta
    speed -= brake * brake_power * delta
    speed = clamp(speed, 0.0, max_speed)

    rotation.y -= steering * steering_speed * delta

    velocity.x = -sin(rotation.y) * speed
    velocity.z = -cos(rotation.y) * speed
    velocity.y -= 20.0 * delta

    move_and_slide()
