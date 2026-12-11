class_name Weapon extends Resource

@export var name : String
@export_category("Weapon Orientation")
@export var weapon_position : Vector3
@export var weapon_rotation : Vector3
@export_category("Weapon Appearance")
@export var mesh : Mesh 
@export_category("Weapon Performance")
@export var mag_count: int
@export var is_empty: bool
@export var fire_rate: float
@export var damage: float
