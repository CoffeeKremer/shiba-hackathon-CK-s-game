extends RigidBody2D


const SPEED = 700
var fromPlayer = false

func _physics_process(delta: float) -> void:
	position.y -= SPEED * delta

func setFromPlayer(varinput: bool) -> void:
	fromPlayer = varinput


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
