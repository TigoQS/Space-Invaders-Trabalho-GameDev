extends Area2D

var dir:int = 1
@export var hspeed: float
@onready var text = $CanvasLayer/Label
@onready var enemy50 = $enemies50
@onready var enemy35_1 = $enemies35_1 
@onready var enemy35_2 = $enemies35_2
@onready var enemy20_1 = $enemies20_1
@onready var enemy20_2 = $enemies20_2
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text.text =""
	text.global_position.x = 0
	text.global_position.y = 0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x += delta * dir * hspeed
	
	if position.x - 255 <= 0 or position.x + 255 >= get_viewport_rect().size.x:
		dir *=-1 
		position.y+=10
	if (enemy50.get_child_count()+enemy35_1.get_child_count()+enemy35_2.get_child_count()+enemy20_1.get_child_count()+enemy20_2.get_child_count()) == 0:
		text.text = "VENCEU"
		await get_tree().create_timer(3).timeout
		get_tree().reload_current_scene()
