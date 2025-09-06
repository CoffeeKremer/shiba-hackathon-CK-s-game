extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0

@onready var sprite = $HealthSprite
var health = 100

signal hit

func _physics_process(_delta: float) -> void:
	
	if (Input.is_action_pressed("move_up")):
		velocity.y = -SPEED
	elif (Input.is_action_pressed("move_down")):
		velocity.y = SPEED
	else:
		velocity.y = 0

	if (Input.is_action_pressed("move_left")):
		velocity.x = -SPEED
	elif (Input.is_action_pressed("move_right")):
		velocity.x = SPEED
	else:
		velocity.x = 0
		
	if (health > 50):
		sprite.play("planeGood")
	elif (health > 20 && health <= 50):
		sprite.play("planeDamaged", 0.75)
	else:
		sprite.play("planeSevere", 0.6)

	move_and_slide()


func _on_area_2d_body_entered(body) -> void:
	if body.is_in_group("enemy_planes"):
		
		hit.emit()
		health -= 10
		body.queue_free()

func getHealth() -> int:
	return health
