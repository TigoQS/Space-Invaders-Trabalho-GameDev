extends Area2D

signal hit_or_lost

@onready var text = $CanvasLayer/Label
@export var speed: float
var returned:= false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text.text = ""
	text.global_position.x = 0
	text.global_position.y = 0
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	translate(transform.y * speed * delta)
	if not get_viewport_rect().has_point(global_position):
		_return_projectile()


func _on_area_entered(area: Area2D) -> void:
	_return_projectile()
	area.queue_free()
	text.text = "PERDEU"
	await get_tree().create_timer(3).timeout
	get_tree().reload_current_scene()
	
func _return_projectile() -> void:
	if returned:
		return

	returned = true
	hit_or_lost.emit()
