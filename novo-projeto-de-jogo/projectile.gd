extends Area2D

signal hit_or_lost


@export var speed: float
var returned:= false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	translate(transform.y * speed * delta)
	if not get_viewport_rect().has_point(global_position):
		_return_projectile()
		hit_or_lost.emit()


func _on_area_entered(area: Area2D) -> void:
	_return_projectile()
	area.queue_free()
	hit_or_lost.emit()
	
func _return_projectile() -> void:
	if returned:
		return

	returned = true
