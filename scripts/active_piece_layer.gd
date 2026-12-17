extends GridMap

# Tetris pieces and rotations
# T piece
var t0 := [Vector3i(0,0,1),Vector3i(1,0,1),Vector3i(2,0,1),Vector3i(1,0,0)]
var t90 := [Vector3i(1,0,0),Vector3i(1,0,1),Vector3i(1,0,2),Vector3i(2,0,1)]
var t180 := [Vector3i(0,0,1),Vector3i(1,0,1),Vector3i(2,0,1),Vector3i(1,0,2)]
var t270 := [Vector3i(1,0,0),Vector3i(1,0,1),Vector3i(1,0,2),Vector3i(0,0,1)]
var t_piece := [t0,t90,t180,t270]

# L piece
var l0 := [Vector3i(0,0,1),Vector3i(1,0,1),Vector3i(2,0,1),Vector3i(2,0,0)]
var l90 := [Vector3i(1,0,0),Vector3i(1,0,1),Vector3i(1,0,2),Vector3i(2,0,2)]
var l180 := [Vector3i(0,0,1),Vector3i(1,0,1),Vector3i(2,0,1),Vector3i(0,0,2)]
var l270 := [Vector3i(1,0,0),Vector3i(1,0,1),Vector3i(1,0,2),Vector3i(0,0,0)]
var l_piece := [l0,l90,l180,l270]

# J piece
var j0 := [Vector3i(0,0,1),Vector3i(1,0,1),Vector3i(2,0,1),Vector3i(0,0,0)]
var j90 := [Vector3i(1,0,0),Vector3i(1,0,1),Vector3i(1,0,2),Vector3i(2,0,0)]
var j180 := [Vector3i(0,0,1),Vector3i(1,0,1),Vector3i(2,0,1),Vector3i(2,0,2)]
var j270 := [Vector3i(1,0,0),Vector3i(1,0,1),Vector3i(1,0,2),Vector3i(0,0,2)]
var j_piece := [j0,j90,j180,j270]

# S piece
var s0 := [Vector3i(0,0,1),Vector3i(1,0,1),Vector3i(1,0,0),Vector3i(2,0,0)]
var s90 := [Vector3i(1,0,0),Vector3i(1,0,1),Vector3i(2,0,1),Vector3i(2,0,2)]
var s180 := [Vector3i(0,0,2),Vector3i(1,0,2),Vector3i(1,0,1),Vector3i(2,0,1)]
var s270 := [Vector3i(0,0,0), Vector3i(0,0,1),Vector3i(1,0,1),Vector3i(1,0,2)]
var s_piece := [s0,s90,s180,s270]

# Z piece
var z0 := [Vector3i(0,0,0),Vector3i(1,0,0),Vector3i(1,0,1),Vector3i(2,0,1)]
var z90 := [Vector3i(2,0,0),Vector3i(2,0,1),Vector3i(1,0,1),Vector3i(1,0,2)]
var z180 := [Vector3i(0,0,1),Vector3i(1,0,1),Vector3i(1,0,2),Vector3i(2,0,2)]
var z270 := [Vector3i(0,0,2),Vector3i(1,0,0),Vector3i(1,0,1),Vector3i(0,0,1)]
var z_piece := [z0,z90,z180,z270]

# I piece
var i0 := [Vector3i(0,0,1),Vector3i(1,0,1),Vector3i(2,0,1),Vector3i(3,0,1)]
var i90 := [Vector3i(2,0,0),Vector3i(2,0,1),Vector3i(2,0,2),Vector3i(2,0,3)]
var i180 := [Vector3i(0,0,2),Vector3i(1,0,2),Vector3i(2,0,2),Vector3i(3,0,2)]
var i270 := [Vector3i(1,0,0),Vector3i(1,0,1),Vector3i(1,0,2),Vector3i(1,0,3)]
var i_piece := [i0,i90,i180,i270]

# O piece
var o := [Vector3i(1,0,0),Vector3i(1,0,1),Vector3i(2,0,0),Vector3i(2,0,1)]
var o_piece := [o,o,o,o] # the one piece is real Ｏ(≧▽≦)Ｏ

# List of all pieces and corresponding mesh ID
var all_pieces := [[t_piece,3], [l_piece,5], [j_piece,2], [s_piece,4], [z_piece,1], [i_piece,7], [o_piece,6]]
# List from which we pick pieces from
var mix_bag := all_pieces.duplicate()

# Index for rotations
var rotate_index : int = 0
# Active piece variable
var active_piece
# Mesh id variable
var mesh_id : int = 0

# Starting position
const start_pos := Vector3i(4,0,-2)
# Current position of our active piece
var current_pos
# Instead of a timer node, we're using "steps". Have to lock game at 60 fps
var steps : Array
const steps_frame : int = 59 # So it moves every 60th frame every second
var directions := [Vector3i.BACK,Vector3i.LEFT,Vector3i.RIGHT]
# Speed at which the pieces fall
var speed : int

# Reference call to another grid map called BoardLayer
@onready var board := $"../BoardLayer"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	newgame()

# Function to call when starting a new game
func newgame():
	steps = [0,0,0] # down, left, right
	speed = 1
	active_piece = pick_piece()
	create_piece()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if (Input.is_action_pressed("down")):
		steps[0] += 10
	if (Input.is_action_pressed("left")):
		steps[1] += 10
	if (Input.is_action_pressed("right")):
		steps[2] += 10
	if (Input.is_action_just_pressed("up")):
		rotate_piece()

	steps[0] += speed # Every frame, speed is added to the steps variable to make it move down
	for i in range(steps.size()):
		if steps[i] > steps_frame: # So on the 60th frame, the piece moves
			move_piece(directions[i])
			steps[i] = 0 # Then we set steps back to 0 to restart the process

# Function for moving pieces
func move_piece(direction):
	if can_move(direction):
		clear_piece()
		current_pos += direction
		draw_piece(active_piece[0][rotate_index], current_pos, mesh_id)
	else:
		if direction == Vector3i.BACK:
			lock_piece()
			board.check_lines()
			active_piece = pick_piece()
			create_piece()

# Lock piece clears the piece on the active piece gridmap and draws it on the board gridmap
func lock_piece():
	clear_piece()
	board.draw_piece(active_piece[0][rotate_index], current_pos, mesh_id)

# Function for rotating pieces, now works even if piece is against the wall
func rotate_piece():
	if can_rotate():
		clear_piece()
		rotate_index = (rotate_index + 1) % 4
		draw_piece(active_piece[0][rotate_index], current_pos, mesh_id)
	elif not can_move(Vector3i.RIGHT):
		clear_piece()
		if active_piece[0] == i_piece:
			current_pos += Vector3i.LEFT # Have to move it twice for i pieces because it functions weird
		current_pos += Vector3i.LEFT
		rotate_piece()
	elif not can_move(Vector3i.LEFT):
		clear_piece()
		if active_piece[0] == i_piece:
			current_pos += Vector3i.RIGHT
		current_pos += Vector3i.RIGHT
		rotate_piece()
	else:
		pass

# Function to draw the piece on the grid map
func draw_piece(piece, pos, mesh):
	for i in piece:
		set_cell_item(pos + i, mesh)

# Function to creating new pieces
func create_piece():
	steps = [0,0,0]
	current_pos = start_pos
	mesh_id = active_piece[1]
	draw_piece(active_piece[0][rotate_index], current_pos, mesh_id)

# Function to pick random piece from mix bag list
func pick_piece():
	var piece
	if mix_bag.is_empty():
		mix_bag = all_pieces.duplicate()
		mix_bag.shuffle()
		piece = mix_bag.pop_front()
	else:
		mix_bag.shuffle()
		piece = mix_bag.pop_front()
	return piece

# Function to clear the trails of pieces
func clear_piece():
	draw_piece(active_piece[0][rotate_index], current_pos, -1)

# Collision logic functions
# Checks if there is free space on the BoardLayer
func is_free(pos):
	return board.get_cell_item(pos) == -1

# Uses is_free function to check if piece can move
func can_move(dir):
	var move = true
	for i in active_piece[0][rotate_index]:
		if not is_free(i + current_pos + dir):
			move = false
	return move

# Rotate logic
func can_rotate():
	var car = true
	var future_rotate = (rotate_index + 1) % 4
	for i in active_piece[0][future_rotate]:
		if not is_free(i + current_pos):
			car = false
	return car
