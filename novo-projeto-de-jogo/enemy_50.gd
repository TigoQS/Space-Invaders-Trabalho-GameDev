extends Area2D

@export var pool: ObjectPool2
var x:int
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	x = randi_range(0,5000)
	if x == 1:	
		var tiro = pool.get_from_pool()
		if tiro:
			tiro.global_position = global_position
