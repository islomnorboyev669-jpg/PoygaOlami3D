
extends AudioStreamPlayer3D

@export var min_pitch: float = 0.8
@export var max_pitch: float = 1.8

var car: Node3D

func _ready():
    car = get_parent()
    stream = load("res://ni Audio/engine_sound.ogg")
    autoplay = false
    play()

func _process(_delta):
    if car == null:
        return

    var speed = float(car.get("speed"))
    var max_speed = max(float(car.get("max_speed")), 1.0)

    var ratio = clamp(speed / max_speed, 0.0, 1.0)
    pitch_scale = lerpf(min_pitch, max_pitch, ratio)
