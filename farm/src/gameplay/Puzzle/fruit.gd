class_name Fruit
extends Node2D

var type :int = 0
@onready var image: AnimatedSprite2D = $Image

func set_frame(framenum:int) -> void:
	type = framenum
	image.frame = framenum
