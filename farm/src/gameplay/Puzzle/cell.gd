class_name Cell
extends Node2D

signal removedFruit(me: Cell,prev_x:int,prev_y:int)#Self, then where it thinks should get fruit from

var selected : bool = false
@export var fruit_start:int = 0
var plot_x: int
var plot_y: int
var prev_x: int
var prev_y: int
@onready var item_holder: Node2D = $ItemHolder


func _ready() -> void:
	if item_holder.get_child_count() > 0:
		item_holder.get_child(0).set_frame(fruit_start)

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("interact") and selected:
		remove_fruit()
		
func assign_coords(X:int,Y:int) -> void:#Plot tells cell it's position in matrix
	plot_x = X
	plot_y = Y
	#Put conditionals for direction here
	prev_x = X-1
	prev_y = Y
#Functions
func remove_fruit() -> void: #Called when tool removes fruit
	if item_holder.get_child_count() > 0:
		var to_remove = item_holder.get_child(0)
		removedFruit.emit(self,prev_x,prev_y)
		to_remove.queue_free()
func roll_fruit() -> Fruit: #Called when plot asks for fruit to be moved down
	#If permitting move
	var result = item_holder.get_child(0)
	item_holder.remove_child(result)
	print("removed child")
	return result
	
func can_give_fruit()->bool: #Returns if has fruit and can give it away
	return item_holder.get_child_count() > 0 and item_holder.get_child(0) is Fruit
func ask_for_fruit()->void:
	removedFruit.emit(self,prev_x,prev_y)
func add_fruit(new_fruit: Fruit):
	item_holder.add_child(new_fruit)
	new_fruit.position = item_holder.position
	print("added child")
#Signals
func _on_area_2d_mouse_entered() -> void:
	selected = true

func _on_area_2d_mouse_exited() -> void:
	selected = false
