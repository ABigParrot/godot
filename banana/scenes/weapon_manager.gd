class_name WeaponManager extends Node3D

var weapon_capacity = 2
var current_weapon

@export var player : Player
@export var weapon_array : Dictionary[int, Weapon]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	
func yahtzee():
	current_weapon = weapon_array[player.weapon_index]
	print(weapon_array[player.weapon_index].name)
	return current_weapon
