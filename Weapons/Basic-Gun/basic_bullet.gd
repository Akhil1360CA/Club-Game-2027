extends Node2D

@export var speed: float = 500.0
var damage: float = 10.0
var knockback_force: int = 5

# Idea is that this bullet will just move to the right locally, and you rotate the entire node from the outside

func _ready() -> void:
	speed = speed * scale.x

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float):
	move_local_x(speed * delta)
	#position.x += speed * delta
	
func destroy_bullet() -> void:
	queue_free()

func _on_area_2d_body_entered(body):
	if body.is_in_group("enemy"):
		body.take_damage(damage, knockback_force, global_position)
		destroy_bullet()


func _on_timer_timeout():
	destroy_bullet()
