class_name Player extends CharacterBody3D

const SPEED = 5.0
const JUMP_VELOCITY = 4.5
const DOUBLE_JUMP_VELOCITY = 7
const sensitivity = 0.2

var jump_count = 2

var random_gun_sounds = ["PEW", "BANG", "POP", "DOOT"]

var weapon_array = ["weap 1", "weap 2", "weap 3", ""]
var weapon_capacity : int
var weapon_index : int
var current_weapon


@onready var weapon_rig = %WeaponRig
@onready var head = %Head
@onready var camera = %Camera3D



func _ready ():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	jump_count = 0
	weapon_index = 0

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
	
	if event.is_action_pressed("next_weapon"):
		print("Tab")
		switch_weapon()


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
	pass
		


func shoot():
	print(random_gun_sounds[randi_range(0,3)])

func switch_weapon():
	print("switch_weapon")
	if weapon_index == 0:
		weapon_index = 1
		weapon_rig.yahtzee()
		return weapon_index
		
	elif weapon_index == 1:
		weapon_index = 0
		weapon_rig.yahtzee()
		return weapon_index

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
