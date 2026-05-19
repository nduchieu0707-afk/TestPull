extends CharacterBody2D

var direction = Vector2.ZERO
var speed: float = 200.0

@onready var animation_Tree = $AnimationTree

#enum Tools {HOE, AXE, WATER}
#var current_tool: Tools = Tools.HOE

var is_action = false
var last_direction: Vector2 = Vector2.DOWN # khởi tạo mặc định
@export var tools_direction: int = 18

signal tool_used(tool_name, use_position)

signal seed_plant(tool_name, use_position)

func _physics_process(delta: float) -> void:
	direction.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	direction.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	
	# QUAN TRỌNG: Cập nhật last_direction khi có input di chuyển
	if direction != Vector2.ZERO:
		last_direction = direction.normalized()
	
	velocity = direction * speed
	
	## Xử lý tool switching
	#tools()
	if is_action == false:
		if direction == Vector2.ZERO:
			animation_Tree.get("parameters/playback").travel("Idle")
		else:
			animation_Tree.get("parameters/playback").travel("Walk")
			animation_Tree.set("parameters/Idle/blend_position", direction)
			animation_Tree.set("parameters/Walk/blend_position", direction)
			animation_Tree.set("parameters/Axe/blend_position", direction)
			animation_Tree.set("parameters/Hoe/blend_position", direction)
			animation_Tree.set("parameters/Water/blend_position", direction)
			move_and_slide()
	# Tính vị trí sử dụng tool
	var tool_pos = position + last_direction * tools_direction
	
	if Input.is_action_just_pressed("action"):
		is_action = true
		animation_Tree.get("parameters/playback").travel("Water")
		tool_used.emit("Water", tool_pos)
	elif Input.is_action_just_pressed("tool_forward"):
		is_action = true
		animation_Tree.get("parameters/playback").travel("Axe")
		tool_used.emit("Axe", tool_pos)
	elif Input.is_action_just_pressed("tool_backward"):
		is_action = true
		animation_Tree.get("parameters/playback").travel("Hoe")
		tool_used.emit("Hoe", tool_pos)
	elif Input.is_action_just_pressed("plant"):
		is_action = true
		tool_used.emit("Plant", tool_pos) # TRUYỀN CÙNG tool_pos
		await get_tree().create_timer(0.5).timeout
		is_action = false
func finished_action():
	is_action = false
#func tools():
	#if Input.is_action_just_pressed("tool_forward") or Input.is_action_just_pressed("tool_backward"):
		#var tool_direction = Input.get_axis("tool_backward", "tool_forward") as int
		#current_tool = posmod(current_tool + tool_direction, Tools.size() as Tools)
		
