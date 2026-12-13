@tool
class_name ASCIITextGrid extends ASCIICustomTextBox


@export_range(1,500) var grid_width: int:
	set(value):
		grid_width = value
		property_changed.emit("grid_width", value)
		
@export_range(1,500) var grid_height: int:
	set(value):
		grid_height = value
		property_changed.emit("grid_height", value)
		
@export var fill_character: String = '.':
	set(value):
		fill_character = value[0] if  value and len(value) > 0 else ' '
		property_changed.emit("fill_character", value)


func _on_property_changed(prop_name, prop_value):
	match prop_name:
		"grid_width":
			_set_dimensions()
			_generate_grid()
		"grid_height":
			_set_dimensions()
			_generate_grid()
		"fill_character":
			_set_dimensions()
			_generate_grid()
		"margins":
			_set_dimensions()
			_generate_grid()
			super._update_margins()
			super._update_protected()
		_:
			super(prop_name, prop_value)
			
func _generate_grid():
	
	var new_text: = ""
	
	#first override the text to be fill characters equal to total length
	for i in range(grid_width):
		for j in range(grid_height):
			new_text += fill_character
			
	set_deferred("text", new_text)
			
func _set_dimensions():
	#have the control exactly match the grid dimensions + margins
	size_tile = Vector2(grid_width+margins[LEFT]+margins[RIGHT]+2, grid_height+margins[TOP]+margins[BOTTOM]+2)
	super._update_size()
