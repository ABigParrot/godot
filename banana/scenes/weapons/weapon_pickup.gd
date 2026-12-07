extends RigidBody3D

var dropped = false

func _ready():
	pass

func _process(delta):
	if dropped == true:
		apply_impulse(transform.basis.x, -transform.basis.z * 10)
		dropped = false


func _on_area_3d_area_entered(area: Area3D) -> void:
	print("Pick up the pistol")
