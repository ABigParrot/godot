extends CharacterBody3D


const SPEED = 5.0
const JUMP_VELOCITY = 4.5
const DOUBLE_JUMP_VELOCITY = 7
const sensitivity = 0.2

var jump_count = 2

var weapon_to_pickup : Node3D
var weapon_to_drop : Node3D

@onready var head = %Head
@onready var camera = %Camera3D
@onready var reach = %Reach
@onready var hand = %Hand

@onready var gun_a = preload("res://scenes/weapons/pistol.tscn")
@onready var gun_a_hr = preload("res://scenes/weapons/pistol_hr.tscn")


func _ready ():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	jump_count = 0

func _unhandled_input(event):
	if event is InputEventMouseMotion:
		rotation_degrees.y -= event.relative.x * sensitivity
		head.rotation_degrees.x -= event.relative.y * sensitivity
		head.rotation_degrees.x = clamp(
			head.rotation_degrees.x,-70.0,70.0
			)
	if event.is_action_pressed("click"):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		
	if event.is_action_pressed("escape"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	

func _process(delta):

	
	if Input.is_action_just_pressed("interact"):
		pickup()
		
		
func _physics_process(delta: float) -> void:
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

	elif Input.is_action_just_released("jump") and velocity.y > 0.0:
		velocity.y = 0.0
		
	
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("left", "right", "forward", "back")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
			
	if Input.is_action_pressed("click"):
		shoot()
		
	move_and_slide()

func pickup():
	if reach.is_colliding():
		if reach.get_collider().get_name() == "pistol":
			print(reach.get_collider().get_name())
			weapon_to_pickup = gun_a_hr.instantiate()
			
		else: weapon_to_pickup = null
	else: weapon_to_pickup = null
	
	if hand.get_child(0) != null:
		if hand.get_child(0).get_name() == "Pistol":
			weapon_to_drop = gun_a.instantiate()
	else: weapon_to_drop = null
	
	if weapon_to_pickup != null:
			if hand.get_child(0) != null:
				get_parent().add_child(weapon_to_drop)
				weapon_to_drop.global_transform = hand.global_transform
				weapon_to_drop.dropped = true
				hand.get_child(0).queue_free()
	else: print(weapon_to_pickup)
		


func shoot():
	print("doot")


### Extra Code ###
#
	#if Input.is_action_just_pressed("jump") and is_on_floor() and jump_count == 0:
		#jump_count += 1
		#velocity.y = JUMP_VELOCITY
		#Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
#
	#elif Input.is_action_just_pressed("jump") and jump_count > 0:
		#velocity.y = DOUBLE_JUMP_VELOCITY
#
	#elif Input.is_action_just_released("jump") and velocity.y > 0.0 and jump_count > 1:
		#jump_count = 0
		#velocity.y = 0.0
		#
### Extra Code ###
