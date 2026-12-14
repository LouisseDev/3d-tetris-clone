extends GridMap

# tetris pieces and rotational
var t0 := [Vector3i(0, 0, 0),Vector3i(0, 0, 1),Vector3i(0, 0, 2),Vector3i(-1, 0, 1)]
var t90 := [Vector3i(0, 0, 0),Vector3i(1, 0, 1),Vector3i(0, 0, 1),Vector3i(-1, 0, 1)]
var t180 := [Vector3i(0, 0, 0),Vector3i(0, 0, 1),Vector3i(0, 0, 2),Vector3i(1, 0, 1)]
var t270 := [Vector3i(1, 0, 1),Vector3i(0, 0, 1),Vector3i(-1, 0, 1),Vector3i(0, 0, 2)]

# mesh id for colors
var mesh_id : int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	draw_piece(t0, Vector3i(20,0,5))

func draw_piece(piece, pos):
	for i in piece:
		set_cell_item(pos + i, 3)
