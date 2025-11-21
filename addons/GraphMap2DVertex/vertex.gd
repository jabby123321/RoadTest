@tool

extends Marker2D
class_name  Vertex

@export var Neighbours: Array[Node2D]

func _process(delta: float) -> void:
	queue_redraw()
	
func _draw() -> void:
	for n in Neighbours:
		draw_line(Vector2.ZERO, n.position - position, Color.hex(0x88001b))
		


@export_tool_button("Create adjoining vertex") var create_vertex_action = create_adjoining_vertex
func  create_adjoining_vertex() -> void:
	var vertex = Vertex.new()
	var parent = get_parent()
	parent.add_child(vertex)
	vertex.position = position + Vector2(10, 10)
	vertex.Neighbours.append(self)
	Neighbours.append(vertex)
	notify_property_list_changed()
