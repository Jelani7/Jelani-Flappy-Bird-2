extends Area2D

var flap_power:float = 5
var grav:float = 10
var velocity:float = 0
var rotation_speed:float = 50
signal lower_pipes 
signal upper_pipes 


# Called when the node nters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.y = position.y + velocity 
	
	velocity += grav * delta 
	#print(position.x)
	
	if Input.is_action_just_pressed("flap"):
		velocity = -flap_power
	
	
	if velocity >= 0:
		rotation += deg_to_rad(rotation_speed) 
		$AnimatedSprite2D.play("Idle")
	elif velocity < 0:
		rotation += deg_to_rad(-rotation_speed)
		$AnimatedSprite2D.play("Flap")
	else: return
	
	rotation = clamp(rotation,deg_to_rad(-30),deg_to_rad(30))


func _on_area_entered(area: Area2D) -> void:
	#print(area.name)
	
	if area.name == "UpperPipe":
		print("Death!!!!")
		queue_free()
	if area.name == "LowerPipe":
		print("Death!!!!!")
		queue_free()
	
#newww
