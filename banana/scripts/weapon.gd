class_name Weapon extends Resource

@export var name : String
@export_category("Weapon Orientation")
@export var posiiton : Vector3
@export var rotation : Vector3
@export_category("Weapon Appearance")
@export var mesh : Mesh 
@export var shadow : bool
@export_category("Weapon Performance")
@export var mag_count: int
@export var is_empty: bool
@export var fire_rate: float
@export var damage: float
