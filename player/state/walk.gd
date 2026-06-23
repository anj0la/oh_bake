extends State
class_name PlayerWalk

@export var _player: Player
@export var _animation: AnimatedSprite2D
@export var max_speed: float = 400.0

func enter() -> void:
	pass
	
func exit() -> void:
	pass
	
func update(_delta: float) -> void:
	pass
	
func physics_update(_delta: float) -> void:
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
		
	if input_dir != Vector2.ZERO:
		if abs(input_dir.x) > abs(input_dir.y):
			_animation.play("walk_right")
			_animation.flip_h = input_dir.x < 0
		else:
			if input_dir.y < 0:
				_animation.play("walk_up")
			else:
				_animation.play("walk_down")
		_player.velocity = input_dir.normalized() * max_speed
		
	else:
		_player.velocity = Vector2.ZERO
		transitioned.emit(self, "idle") 

	_player.move_and_slide()
	
