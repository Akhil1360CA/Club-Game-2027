extends CharacterBody2D


const SPEED = 300.0

var strength: int = 20
var last_direction: Vector2 = Vector2.RIGHT
var is_attacking: bool = false
var hitbox_offset: Vector2

@onready var animated_sprite_2d = $AnimatedSprite2D
@onready var swing_sword = $SwingSword
@onready var hitbox = $Hitbox

func _ready() -> void:
	hitbox_offset = hitbox.position

func _physics_process(_delta: float) -> void:
	# Disable hitbox until player is attacking
	hitbox.monitoring = false
	
	if Input.is_action_just_pressed("attack") and not is_attacking:
		attack()
		
	process_movement()
	update_hitbox_offset()
	process_animation(last_direction)
	move_and_slide()


# ----------------------------------------------------------------
# MOVEMENT & ANIMATION
# ----------------------------------------------------------------
func process_movement() -> void:
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction = Input.get_vector("left", "right", "up", "down")
	
	if direction != Vector2.ZERO:
		velocity = direction * SPEED
		last_direction = direction
	else:
		velocity = Vector2.ZERO


func process_animation(direction: Vector2) -> void:
	if is_attacking:
		return
		
	if velocity != Vector2.ZERO:
		play_animation("run", direction)
	else:
		play_animation("idle", direction)


func play_animation(prefix: String, dir: Vector2) -> void:
	if dir.x != 0:
		animated_sprite_2d.flip_h = dir.x < 0
		animated_sprite_2d.play(prefix + "_right")
	elif dir.y < 0:
		animated_sprite_2d.play(prefix + "_up")
	elif dir.y > 0:
		animated_sprite_2d.play(prefix + "_down")


# ----------------------------------------------------------------
# ATTACK
# ----------------------------------------------------------------
func attack() -> void:
	is_attacking = true
	hitbox.monitoring = true
	swing_sword.play()
	play_animation("attack", last_direction)


func _on_animated_sprite_2d_animation_finished():
	if is_attacking:
		is_attacking = false


# ----------------------------------------------------------------
# HITBOX
# ----------------------------------------------------------------
func update_hitbox_offset() -> void:
	var x := hitbox_offset.x
	var y := hitbox_offset.y
	
	match last_direction:
		Vector2.RIGHT:
			hitbox.position = Vector2(x, y)
		Vector2.LEFT:
			hitbox.position = Vector2(-x, y)
		Vector2.UP:
			hitbox.position = Vector2(y, -x)
		Vector2.DOWN:
			hitbox.position = Vector2(y, x)


func _on_hitbox_body_entered(body) -> void:
	if is_attacking and body.is_in_group("enemy"):
		body.take_damage(strength, position)
