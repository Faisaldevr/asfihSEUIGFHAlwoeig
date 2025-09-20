extends CharacterBody2D

# Assumptions: spritesheet has frames of FRAME_W x FRAME_H pixels.
const SPRITE_PATH = "res://assets/sprites/demon_spritesheet.png"
const FRAME_W := 32
const FRAME_H := 32

# animation ranges (inclusive)
const RANGES = {
    "idle":  [0, 5],
    "walk":  [6, 17],
    "attack":[18, 33],
    "die":   [34, 44]
}

@onready var anim: AnimatedSprite2D = $Animated
var health := 100
var state := "idle"
var speed := 60
var target := Vector2.ZERO

func _ready():
    _create_animations()
    anim.play("idle")

func _process(delta):
    # simple behavior: if player exists, move towards them slowly and attack if close
    var player = get_node_or_null("/root/Main/PlayerInstance")
    if player:
        target = player.global_position
        var dist = global_position.distance_to(target)
        if dist > 120:
            state = "walk"
            var dir = (target - global_position).normalized()
            global_position += dir * speed * delta
            anim.flip_h = dir.x < 0
        elif dist <= 120 and dist > 48:
            state = "attack"
        else:
            state = "idle"
    else:
        state = "idle"
    if state != anim.animation:
        anim.play(state)

func _create_animations():
    # Load image, slice into atlas frames, and create SpriteFrames resource programmatically.
    var img = ImageTexture.create_from_image(Image.new())
    var tex = load(SPRITE_PATH)
    if not tex:
        push_error("Failed to load sprite: %s" % SPRITE_PATH)
        return
    var img_tex : Texture2D = tex
    var img_size = img_tex.get_size()
    var cols = int(img_size.x / FRAME_W)
    var rows = int(img_size.y / FRAME_H)
    var frames = []
    for y in range(rows):
        for x in range(cols):
            var region = Rect2(x * FRAME_W, y * FRAME_H, FRAME_W, FRAME_H)
            var at = AtlasTexture.new()
            at.atlas = img_tex
            at.region = region
            frames.append(at)
    var frames_res = SpriteFrames.new()
    for name in RANGES.keys():
        frames_res.add_animation(name)
        var r = RANGES[name]
        for i in range(r[0], r[1] + 1):
            if i >= 0 and i < frames.size():
                frames_res.add_frame(name, frames[i])
        frames_res.set_animation_speed(name, 8) # 8 fps default
        frames_res.set_animation_loop(name, true)
    anim.frames = frames_res
