extends Node2D

@export var enemyScene: PackedScene
const bullet = preload("res://scenes/bullet.tscn")
const rocket = preload("res://scenes/rocket.tscn")

var allowBulletFiring = false
var allowRocketFiring = false

@onready var leftMussel = $playerPlane/gunBarrelLeft 
@onready var rightMussel = $playerPlane/gunBarrelRight

@onready var leftRocket = $playerPlane/rocketLeft
@onready var rightRocket = $playerPlane/rocketRight

@onready var sprite = $bullet/bullet

func _on_spawn_timer_timeout():
	# Create a new instance of the Mob scene.
	var mob = enemyScene.instantiate()

	# Choose a random location on Path2D.
	var mob_spawn_location = $enemyPath/enemySpawnLocations
	mob_spawn_location.progress_ratio = randf()

	# Set the mob's position to the random location.
	mob.position = mob_spawn_location.position

	# Set the mob's direction perpendicular to the path direction.
	var direction = mob_spawn_location.rotation + PI / 2

	# Add some randomness to the direction.
	direction += randf_range(-PI / 4, PI / 4)
	mob.rotation = direction

	# Choose the velocity for the mob.
	var velocity = Vector2(randf_range(150.0, 250.0), 0.0)
	mob.linear_velocity = velocity.rotated(direction)

	# Spawn the mob by adding it to the Main scene.
	add_child(mob)

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("fire_bullet") && allowBulletFiring:
		allowBulletFiring = false
		$playerPlane/bulletTimer.start(0.1)
		
		
		var bulletInstanceLeft = bullet.instantiate()
		add_child(bulletInstanceLeft)
		var bulletInstanceRight = bullet.instantiate()
		add_child(bulletInstanceRight)
		
		
			
		bulletInstanceLeft.global_position = leftMussel.global_position
		bulletInstanceRight.global_position = rightMussel.global_position
		
		bulletInstanceLeft.get_node("bulletSprite").flip_v = true
		bulletInstanceRight.get_node("bulletSprite").flip_v = true
		
		bulletInstanceLeft.fromPlayer = true
		bulletInstanceRight.fromPlayer = true
		
		

	if Input.is_action_just_pressed("launch_rocket") && allowRocketFiring:
		allowRocketFiring = false
		$playerPlane/rocketTimer.start(1)
		
		var rocketLeft = rocket.instantiate()
		add_child(rocketLeft)
		var rocketRight = rocket.instantiate()
		add_child(rocketRight)
		
		rocketLeft.global_position = leftRocket.global_position
		rocketRight.global_position = rightRocket.global_position
		
		rocketLeft.setFromPlayer(true)
		rocketRight.setFromPlayer(true)
	
	
	if $playerPlane.getHealth() <= 0:
		get_tree().reload_current_scene()
	
func _on_bullet_timer_timeout() -> void:
	allowBulletFiring = true


func _on_rocket_timer_timeout() -> void:
	allowRocketFiring = true
