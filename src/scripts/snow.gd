extends Node2D

@export var flake_count := 150
@export var pixel_size := 4.0
@export var wind := -120.0
@export var color := Color.WHITE

var flakes = []
var time := 0.0

func _ready() -> void:
	var screen = get_viewport_rect().size
	for i in flake_count:
		var depth = [1, 1, 1, 2, 2, 3].pick_random()
		flakes.append({
			"pos": Vector2(randf() * screen.x, randf() * screen.y),
			"depth": depth,
			"phase": randf() * TAU
		})

func _process(delta: float) -> void:
	time += delta
	var screen = get_viewport_rect().size
	for f in flakes:
		f.pos.x += wind * f.depth * 0.5 * delta
		f.pos.y += 35.0 * f.depth * delta
		f.pos.x = wrapf(f.pos.x, -20.0, screen.x + 20.0)
		f.pos.y = wrapf(f.pos.y, -20.0, screen.y + 20.0)
	queue_redraw()

func _draw() -> void:
	for f in flakes:
		var sway = Vector2(sin(time * 2.0 + f.phase) * 6.0, 0)
		var p = (f.pos + sway).snapped(Vector2(pixel_size, pixel_size))
		var c = Color(color, 0.35 + 0.2 * f.depth)
		var s = pixel_size

		if f.depth == 3:
			draw_rect(Rect2(p + Vector2(-s, 0), Vector2(s * 3, s)), c)
			draw_rect(Rect2(p + Vector2(0, -s), Vector2(s, s * 3)), c)
		else:
			draw_rect(Rect2(p, Vector2(s, s) * f.depth), c)
