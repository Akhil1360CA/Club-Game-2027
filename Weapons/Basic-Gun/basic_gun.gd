extends Weapon

const BASIC_BULLET = preload("uid://4rpone2cwr55")
@onready var marker_2d = $Marker2D

# Override for weapon class
func _perform_attack() -> void:
	var bullet_inst = BASIC_BULLET.instantiate()
	bullet_inst.position = marker_2d.global_position
	bullet_inst.rotation = global_rotation
	bullet_inst.scale += global_scale - Vector2(1, 1)
	bullet_inst.knockback_force = knockback_froce
	get_tree().current_scene.add_child(bullet_inst)
