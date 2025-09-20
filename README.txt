Godot Demon Boss Demo
=====================

What is included
- A minimal Godot 4 project structure.
- scenes/Main.tscn: root scene to run.
- scenes/Player.tscn: simple player placeholder.
- scenes/Boss.tscn: boss that uses the provided spritesheet.
- scripts/*: GDScript code for the boss, player, and main logic.
- assets/sprites/demon_spritesheet.png: the provided spritesheet (auto-sliced by the boss script).

Notes & assumptions
- The script automatically slices the spritesheet into 32x32 frames (9 columns x 5 rows -> 45 frames).
  If your actual frame size is different, edit `FRAME_W` and `FRAME_H` at the top of scripts/boss.gd.
- Animations are mapped to these frame ranges:
  idle: frames 0-5
  walk: frames 6-17
  attack: frames 18-33
  die: frames 34-44
  Adjust ranges in scripts/boss.gd if they don't match your sheet.

How to open
1. Copy the folder into your Godot projects directory or open with Godot 4.
2. Open project.godot and run.
3. Tweak frame size or animation ranges if needed.

If you want, I can adapt the slicing to a different frame size or create per-frame SpriteFrames resources exported for Godot's editor.
