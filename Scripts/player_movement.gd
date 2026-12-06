extends CharacterBody2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_pressed("move_right"):
		# 6ofps * 3 = 180 pixels per second
		# Increase number (3) = faster
		position.x += 5
		$AnimatedSprite2D.flip_h = false
		$AnimatedSprite2D.play("walk")
		print("walking right")
		
	elif Input.is_action_pressed("move_left"):
		position.x -= 5
		$AnimatedSprite2D.flip_h = true
		$AnimatedSprite2D.play("walk")
		print("walk left")
	
	elif Input.is_action_pressed("move_up"):
		position.y -= 5
		$AnimatedSprite2D.play("walk")
	
	elif Input.is_action_pressed("move_down"):
		position.y += 5
		$AnimatedSprite2D.play("walk")
	
	else:
		$AnimatedSprite2D.stop()
		$AnimatedSprite2D.frame = 0
	
