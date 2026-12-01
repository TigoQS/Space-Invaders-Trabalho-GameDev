extends Area2D

@export var hspeed: float
@export var pool: ObjectPool

var counter:int = 50

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _process(delta: float) -> void:
	if counter == 0:
		get_tree().reload_current_scene()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var dx = Input.get_axis("left", "right")
	position.x += dx*delta*hspeed
	
	if Input.is_action_just_pressed("shoot"):
		print("gol")
		var tiro = pool.get_from_pool()
		if tiro:
			tiro.global_position = global_position
			await get_tree().create_timer(0.2)
	
