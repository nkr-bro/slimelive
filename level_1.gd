extends Node2D
var run = true
var c = Vector2i(1,6)
var f = Vector2i(6,1)
var move = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
func d(direction):
	if run:
		var l =c
		while $TileMapLayer.get_cell_source_id(c +direction) == 0:
				$TileMapLayer.set_cell(c,4,Vector2i(0,0))
				c += direction
				var t = create_tween()
				t.tween_property($NewPiskel26,"position",$TileMapLayer.map_to_local(c),0.15)
				await t.finished
				run = false
		if l != c:
			move += 1
			
	
	run = true
	
	if f == c:
		$CanvasLayer/Panel.show()

	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("restart"):
		get_tree().reload_current_scene()
	if Input.is_action_just_pressed("ui_right"):
		d(Vector2i.RIGHT)
	if Input.is_action_just_pressed("ui_left"):
		d(Vector2i.LEFT)
	if Input.is_action_just_pressed("ui_up"):
		d(Vector2i.UP)
	if Input.is_action_just_pressed("ui_down"):
		d(Vector2i.DOWN)
		
	$CanvasLayer/Label.text = "MOVE %d" % move

	

	


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://level_2.tscn")


func _on_button_2_pressed() -> void:
	get_tree().reload_current_scene()


func _on_restart_pressed() -> void:
	get_tree().reload_current_scene()


func _on_button_3_pressed() -> void:
	get_tree().change_scene_to_file("res://main.tscn")
