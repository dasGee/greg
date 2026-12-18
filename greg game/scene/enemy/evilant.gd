extends enemyman
var dir:int = 0
@export var waitforshoot = 10.5
var playered
var heee = false
var vvv = false
var jump = false
var canjump=true
@export var shooting = false
@export var jumpcool=4.5
var canshoot = true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super()
	$Timer2.wait_time=waitforshoot

func _process(delta: float) -> void:
	$GunNotGuntastic/PointLight2D.global_rotation=0

func aim():
	$AnimationPlayer.play("aim")
func shoot():
	if $look.get_collider()==playered:
		g.health-=6

func _physics_process(_delta: float) -> void:
	if shooting == false and vvv == false:
		if canjump==false and jump == false:
			linear_velocity.x = 100 * dir
		if dir == -1 and (jump == false and canjump==true):
			if $RayCast2D4.is_colliding()==false:
				canjump=false
				jump=true
				linear_velocity.y = -355
				await get_tree().create_timer(0.1).timeout
				linear_velocity.x = -255
				await get_tree().create_timer(0.5).timeout
				jump=false
				await get_tree().create_timer(jumpcool).timeout
				canjump=true
		elif dir == 1 and (jump == false and canjump==true):
			if $RayCast2D3.is_colliding()==false:
				canjump=false
				jump=true
				linear_velocity.y = -355
				await get_tree().create_timer(0.1).timeout
				linear_velocity.x = 255
				await get_tree().create_timer(0.5).timeout
				jump=false
				await get_tree().create_timer(5).timeout
				canjump=true
	playered = get_tree().current_scene.find_child("player")
	$look.global_position=global_position
	$look.target_position=playered.global_position-global_position
	$Line2D.set_point_position(1,$Line2D.to_local($Line2D/RayCast2D.get_collision_point()))
	if $look.get_collider()==playered and canshoot == true and $AnimationPlayer.is_playing()==false:
		canshoot = false
		$Timer2.start()
		shooting = true
		aim()
	#okay im sorry to whoever's looking at this
	if global_position.distance_to(playered.global_position) < 800 and shooting == false:
		if playered.global_position.x > global_position.x+15 or ($look.get_collider()!=playered and playered.global_position.x > global_position.x+15)and $look.get_collider()!=playered and shooting == false:
			dir = 1
			sprit.flip_h = true
			$AnimatedSprite2D.play("walk")
		elif playered.global_position.x < global_position.x-15 or ($look.get_collider()!=playered and playered.global_position.x < global_position.x-15)and $look.get_collider()!=playered and shooting == false:
			dir = -1
			sprit.flip_h = false
			$AnimatedSprite2D.play("walk")
		else:
			$AnimatedSprite2D.play("stand")
			dir = 0
	else:
		$AnimatedSprite2D.play("stand")
		dir = 0
	$GunNotGuntastic.look_at(playered.global_position)
	$Line2D.rotation=$GunNotGuntastic.rotation
	if $GunNotGuntastic.global_rotation_degrees > 90 or $GunNotGuntastic.global_rotation_degrees < -90:
		$GunNotGuntastic.scale= Vector2(0.3,-0.3)
		$Line2D.scale=Vector2(1,-1)
	elif $GunNotGuntastic.global_rotation_degrees < 90 or $GunNotGuntastic.global_rotation_degrees > -90:
		$GunNotGuntastic.scale= Vector2(0.3,0.3)
		$Line2D.scale=Vector2(1,1)
	if heee==false and shooting==false:
		if $RayCast2D.is_colliding():
			heee=true
			$Node2D.scale=Vector2(0.35,0.35)
			$AnimationPlayer.play("goup")
			linear_velocity.y = -555
			$Timer.start()
			await get_tree().create_timer(0.1).timeout
			linear_velocity.x += -155
		elif $RayCast2D2.is_colliding():
			heee=true
			$Node2D.scale=Vector2(-0.35,0.35)
			$AnimationPlayer.play("goup")
			linear_velocity.y = -555
			$Timer.start()
			await get_tree().create_timer(0.1).timeout
			linear_velocity.x += -155


func _on_timer_timeout() -> void:
	if vvv == false:
		vvv = true
		$Timer.start()
		if $RayCast2D.is_colliding():
			heee=true
			$Node2D.scale=Vector2(0.35,0.35)
			$AnimationPlayer.play("goup")
			linear_velocity.y = -555
			$Timer.start()
			linear_velocity.x += 155
			await get_tree().create_timer(0.1).timeout
			linear_velocity.x += -311
		elif $RayCast2D2.is_colliding():
			heee=true
			$Node2D.scale=Vector2(-0.35,0.35)
			$AnimationPlayer.play("goup")
			linear_velocity.y = -555
			$Timer.start()
			linear_velocity.x += -155
			await get_tree().create_timer(0.1).timeout
			linear_velocity.x += 311
	else:
		heee = false
		vvv=false


func _on_timer_2_timeout() -> void:
	canshoot=true
