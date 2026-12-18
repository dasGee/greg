extends CharacterBody2D

@export var maxhealth: int
@onready var spr: AnimatedSprite2D = $SubViewport/AnimatedSprite2D

var getdown = 1.0
var speedmuilt =1.0
var rng = RandomNumberGenerator.new()
const SPEED = 150.0
var JUMP_VELOCITY = -450.0
var canjump = false

var config = ConfigFile.new()
var erre = config.load("user://Greg.cfg")

@onready var TemCur = $anchor / placeholder

var ui1 = preload("res://prettyscene/background.tscn")
var ui2 = preload("res://scene/verymisc/canvas_layer.tscn")

func _changetool(num):
	g.current = num
	if g.lock or g.tools.get(num) is String or g.tools.get(num) == null:
		return
	else:
		TemCur.queue_free()
		TemCur = g.tools.get(num).instantiate()
		$anchor.add_child(TemCur)

func _wobble():
	_changetool(g.current)

func _gothit(_meh):
	if get_tree()!=null:
		JUMP_VELOCITY = -200
		velocity.y = JUMP_VELOCITY
		spr.play("gethit")
		g.canHealth = false
		$AnimationPlayer.play("gothit")
		await get_tree().create_timer(0.5).timeout
		$AnimationPlayer.stop()
		g.canHealth = true


func _ready():
	$Sprite2D.material.set_shader_parameter("output_palette_texture",load("res://asest/sprite/pallte/"+config.get_value("settings","palette","default")+".png"))
	for a in g.DefaultTools:
		if g.DefaultTools[a] is not String:
			if g.DefaultTools[a] == load("res://scene/gregtool/openHand.tscn"):
				g.DefaultTools[a] = "none"
	if get_tree().current_scene.dark == true:
		$PointLight2D.visible = true
	g.healthChange.connect(_gothit)
	g.toolr.connect(_wobble)
	var va1 = ui1.instantiate()
	var va2 = ui2.instantiate()
	va1.name = "backgroove"
	get_tree().current_scene.add_child(va1)
	va2.name = "ui"
	get_tree().current_scene.add_child(va2)
	for a in 4:
		if g.DefaultTools.get(a+1) is not String:
			g.tools.set(a+1,g.DefaultTools.get(a+1))
		elif g.tools.get(a+1) is String:
			g.tools.set(a+1,load("res://scene/gregtool/openHand.tscn"))
	if randi_range(1,91)==1:#because just having car key man every now and then wasnt enough
		await get_tree().create_timer(2.5).timeout
		$AnimationPlayer.play("BACKFLIP")

func _jump():
	JUMP_VELOCITY = -350 - abs(velocity.x * 0.45)
	velocity.y = JUMP_VELOCITY
	canjump = false
	if velocity.x > 0: velocity.x += 25 #what is this for i forgot
	elif velocity.x < 0: velocity.x -= 25

func _physics_process(delta: float) -> void :
	if Input.is_action_just_pressed("tool_one"):
		_changetool(1)
	if Input.is_action_just_pressed("tool_two"):
		_changetool(2)
	if Input.is_action_just_pressed("tool_three"):
		_changetool(3)
	if Input.is_action_just_pressed("tool_four"):
		_changetool(4)

	if not is_on_floor() and get_tree().paused == false:
		velocity += get_gravity() * delta * getdown

	if is_on_floor() and canjump == false:
		canjump = true

	if (Input.is_action_pressed("jump") or Input.is_action_pressed("up")) and canjump == true:
		_jump()

	var direction: = Input.get_axis("left", "right")

	if direction > 0:
		$toolsies/Anchortool.rotation_degrees=-60
		$toolsies/Anchortool.scale = Vector2(-0.5,0.5)
		spr.flip_h = true
	if direction < 0:
		spr.flip_h = false
		$toolsies/Anchortool.rotation_degrees=60
		$toolsies/Anchortool.scale = Vector2(0.5,0.5)
	if g.canHealth == true:
		if is_on_floor():
			if direction == 0:
				spr.play("idle")
			else:
				spr.play("walk")
		else:
			spr.play("jump")

	if direction and g.canHealth == true:
		velocity.x = lerp(velocity.x, SPEED * direction * speedmuilt, 0.2)
	else:
		velocity.x = lerp(velocity.x, 0.0, 0.2)
		
	if get_tree().current_scene.water == true:
		g.inwater = true

	move_and_slide()

	for i in get_slide_collision_count():
		var c = get_slide_collision(i)
		if c.get_collider() is RigidBody2D:
			c.get_collider().apply_central_impulse( - c.get_normal() * 80)
