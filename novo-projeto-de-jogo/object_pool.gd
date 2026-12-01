class_name ObjectPool
extends Node

@export var object_scene: PackedScene
@export var pool_size: int

var objects: Array[Area2D]
var available: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	objects.resize(pool_size)
	for i in range(pool_size):
		objects[i] = object_scene.instantiate()
		objects[i].process_mode = Node.PROCESS_MODE_DISABLED
		objects[i].hide()
		add_child(objects[i])
		objects[i].hit_or_lost.connect(return_to_pool.bind(objects[i]))
	available = pool_size
	
func get_from_pool() -> Node2D:
	if available == 0:
		return null
	available -= 1
	var obj = objects[0]
	objects[0] = objects[available]
	objects[available] = null
	if obj:
		obj.show()
		obj.process_mode = Node.PROCESS_MODE_ALWAYS
		obj.returned = false
	return obj

func return_to_pool(obj: Node2D) -> void:
	print("available: ", available, " | pool_size: ", pool_size, " | obj: ", obj)
	obj.call_deferred("set_process_mode", Node.PROCESS_MODE_DISABLED)
	obj.hide()
	await get_tree().create_timer(0.1).timeout
	objects[available] = obj
	available += 1
	print(available)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
