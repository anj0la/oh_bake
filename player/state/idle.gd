extends State
class_name PlayerIdle

@export var _animation: AnimatedSprite2D

func enter() -> void:
	_animation.play("idle")
	pass
	
func exit() -> void:
	pass # we don't stop the animation because we always call enter() on the
		 # the following state 
	
func update(_delta: float) -> void:
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	if input_dir:
		transitioned.emit(self, "walk") # idle -> walk
