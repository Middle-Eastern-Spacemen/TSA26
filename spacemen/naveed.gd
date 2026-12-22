extends CharacterBody2D

@onready var spr: AnimatedSprite2D = $Sprite2D
@export var has_parallax: bool = false
@export var parallax_speed: float = 15
@onready var world: Node2D = $".."


const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var parallax

func _ready() -> void:
	if has_parallax:
		parallax = $background

func play_anim(c,anim):
	if c:
		spr.play(anim)

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("up") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	var can_change_anim = true
	if velocity.y > 0:
		play_anim(true,"fall")
		print("ahhh!!!", spr.frame)
		can_change_anim = false
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
		if can_change_anim:
			play_anim(can_change_anim,"move")
		spr.flip_h = direction < 0
		if has_parallax:
			parallax.autoscroll = Vector2(-direction * parallax_speed,0)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		if can_change_anim:
			play_anim(can_change_anim,"default")
		if has_parallax:
			parallax.autoscroll = Vector2.ZERO
	if position.y > 768:
		get_tree().reload_current_scene()
	move_and_slide()
