extends GridMap

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass

func draw_piece(piece, pos, mesh):
	for i in piece:
		set_cell_item(pos + i, mesh)

# Function to check if there are any completed lines
func check_lines():
	var row = 20
	while row > 0:
		var count = 0
		for i in range(10):
			if not is_free(Vector3i(i+1, 0, row)):
				count += 1
		if count == 10:
			rows_down(row)
		else:
			row -= 1

func is_free(pos):
	return get_cell_item(pos) == -1

# Function to move all the rows down from the completed lines
func rows_down(row):
	var mesh
	for i in range(row, 1, -1):
		for j in range(10):
			mesh = get_cell_item(Vector3i(j+1, 0, i-1))
			set_cell_item(Vector3i(j+1, 0, i), mesh)
