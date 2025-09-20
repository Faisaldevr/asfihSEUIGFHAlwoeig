extends CharacterBody2D

var speed := 180

func _physics_process(delta):
    var input_vec = Vector2.ZERO
    input_vec.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
    input_vec.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
    if input_vec.length() > 0:
        input_vec = input_vec.normalized() * speed
    velocity = input_vec
    move_and_slide()
