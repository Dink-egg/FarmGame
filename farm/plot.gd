class_name Plot
extends Node2D
#Used to predefine 2d array
@export var width : int
@export var height : int
#Plot should answer all positional questions
@onready var cell_manager: Node2D = $CellManager
var all_cells: Array #Saved list of all cells in level
var plot_map: Array[Array] #2D matrix of how cells are adjacent on map

func _ready() -> void: #Need to connect all cells together
	all_cells = cell_manager.get_children()
	make_2d_array()#Creates 2D array of null values
	create_plot_map()#Fills array with cells in cellmanager
	set_up_connections()#Sets up signal connections with all cells 
	
func make_2d_array()->void:
	for i in width:
		plot_map.append([])
		for j in height:
			plot_map[i].append(null)
	
func create_plot_map(): #Need to update when empty cells are made
	for i in all_cells.size():
		if not (all_cells[i] is Cell):
			print("Not cell")
		var map_cord = all_cells[i].position
		var x_check = int((map_cord.x-16)/32)
		var y_check = int((map_cord.y-16)/32)
		print(x_check,y_check)
		if (x_check<width and y_check<height): 
			plot_map[x_check][y_check] = all_cells[i]
			all_cells[i].assign_coords(x_check,y_check)
		else:
			push_error("Plot height or width is set up incorrectly")
func set_up_connections()->void:
	for i in all_cells.size():
		all_cells[i].removedFruit.connect(update_cell)
func update_cell(new_cell: Cell,prev_x:int,prev_y:int) -> void:
	if prev_x >= 0 and prev_x<width and prev_y >= 0 and prev_y<height:
		roll_down(new_cell,prev_x,prev_y)
	else:
		print("Outside limits, done")


func roll_down(new_cell: Cell,prev_x:int,prev_y:int) -> void: #When fruits are removed and need to be rolled down call this
	var prev_cell:Cell = plot_map[prev_x][prev_y]
	if prev_cell.can_give_fruit():
		new_cell.add_fruit(prev_cell.roll_fruit())
		update_cell(prev_cell,prev_cell.prev_x,prev_cell.prev_y)
