#class_name ASCIIGridCharacter extends Node
#
#@export var position : Vector2i
#signal property_changed(name, value)
#
#func _ready():
	#property_changed.connect(_on_property_changed)
#
#
#@export var character: String = '#':
	#set(value):
		#character = value[0] if  value and len(value) > 0 else ' '
		#property_changed.emit("character", value)
#
#
#func _on_property_changed(_prop_name, _prop_value):
	#character
