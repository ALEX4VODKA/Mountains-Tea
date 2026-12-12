extends Area2D

@export_enum("tea_leaves", "spring_water", "firewood") var resource_id: String = "tea_leaves"

var player_in_range := false

@onready var prompt_label: Label = $PromptLabel
@onready var visual: Polygon2D = $Visual


func _ready() -> void:
	prompt_label.visible = false
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	_update_visual_color()


func _process(_delta: float) -> void:
	if player_in_range and Input.is_action_just_pressed("interact"):
		print("Collected: %s" % resource_id)
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_in_range = true
		prompt_label.visible = true


func _on_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_in_range = false
		prompt_label.visible = false


func _update_visual_color() -> void:
	if resource_id == "spring_water":
		visual.color = Color(0.32, 0.66, 0.88, 1.0)
	elif resource_id == "firewood":
		visual.color = Color(0.55, 0.33, 0.16, 1.0)
	else:
		visual.color = Color(0.26, 0.68, 0.28, 1.0)
