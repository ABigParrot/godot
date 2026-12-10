@tool 

extends Node3D

#@export var WEAPON_MANAGER : WeaponManager
@export var WEAPON_TYPE: Weapon:
	set(value):
		WEAPON_TYPE = value
		if is_node_ready():
			load_weapon()
		
@onready var weapon_mesh : MeshInstance3D = %WeaponMesh
@onready var weapon_shadow : MeshInstance3D = %WeaponShadow

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	load_weapon()

func load_weapon() -> void:
	weapon_mesh.mesh = WEAPON_TYPE.mesh
	position = WEAPON_TYPE.posiiton
	rotation_degrees = WEAPON_TYPE.rotation
	weapon_shadow.visible = WEAPON_TYPE.shadow
