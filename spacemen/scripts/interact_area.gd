extends Node2D

@export_enum ("E", "Click") var interact_method : int
@export var item_giver : bool = false
@export var requires_item : bool = false # essentially pointless atp
@export var item_name : String
@onready var sprite_2d: Sprite2D = $Sprite2D

var char_in_area : bool = false
signal interacted

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		char_in_area = true
		sprite_2d.visible = true
		print("Character has entered the area. Lock on target.")

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body is CharacterBody2D:
		char_in_area = false
		sprite_2d.visible = false
		print("Character has exited the area. Mission failed.")

func _input(event: InputEvent) -> void:
	if event is InputEventKey and char_in_area:
		if event.is_action_pressed("interact"):
			print("Mission success! Target has interacted with the area.")
			emit_signal("interacted",item_name)
