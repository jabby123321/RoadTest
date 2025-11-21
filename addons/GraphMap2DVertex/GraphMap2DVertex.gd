@tool
extends EditorPlugin

func _enter_tree() -> void:
	add_custom_type("GraphMap2DVertex", "Node2d", preload("res://addons/GraphMap2DVertex/vertex.gd"), preload("res://icon.svg"))


func _exit_tree() -> void:	
	remove_custom_type("GraphMap2DVertex")
	
