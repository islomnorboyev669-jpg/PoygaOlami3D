
extends CanvasLayer

func _ready():
    create_action("accelerate")
    create_action("brake")
    create_action("steer_left")
    create_action("steer_right")
    create_action("handbrake")

    add_button("◀", Vector2(25, -130), "steer_left")
    add_button("▶", Vector2(145, -130), "steer_right")
    add_button("GAZ", Vector2(-145, -130), "accelerate", true)
    add_button("TORMOZ", Vector2(-275, -130), "brake", true)
    add_button("QO'L TORMOZ", Vector2(-145, -245), "handbrake", true)

func create_action(action_name: String):
    if not InputMap.has_action(action_name):
        InputMap.add_action(action_name)

func add_button(button_text: String, offset: Vector2, action: String, right_side := false):
    var button = Button.new()
    button.text = button_text
    button.custom_minimum_size = Vector2(110, 90)

    if right_side:
        button.anchor_left = 1.0
        button.anchor_right = 1.0
    else:
        button.anchor_left = 0.0
        button.anchor_right = 0.0

    button.anchor_top = 1.0
    button.anchor_bottom = 1.0
    button.offset_left = offset.x
    button.offset_right = offset.x + 110
    button.offset_top = offset.y
    button.offset_bottom = offset.y + 90

    add_child(button)

    button.button_down.connect(
        func(): Input.action_press(action)
    )
    button.button_up.connect(
        func(): Input.action_release(action)
    )
