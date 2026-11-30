extends Node2D
class_name Weapon

# This is the base weapon class that contains some base things all weapons should have

@export var damage: float = 10.0
@export var knockback_froce: int = 5
@export var cooldown: float = 0.3

var _can_attack := true

# The player would call attack
# Im thinking maybe it would be better to handle cooldown logic 
# in the player script? This works for now.
func attack() -> void:
	if not _can_attack:
		return
	_can_attack = false
	_perform_attack()
	await get_tree().create_timer(cooldown).timeout
	_can_attack = true

# Subclasses override this, not attack()
func _perform_attack() -> void:
	pass
