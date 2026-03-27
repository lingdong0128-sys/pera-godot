extends RichTextLabel

@onready var input_box = $"../LineEdit"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	append_text("\nWelcome to Godot!!!") # Replace with function body.
	
func typewriter(append_newtext):
	append_text(append_newtext+"\n")
	var total_text=get_total_character_count()
	var new_len = append_newtext.length()
	visible_characters = total_text - new_len - 1
	for i in range(total_text+1):
		visible_characters+=1
		await get_tree().create_timer(0.05).timeout

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_line_edit_text_submitted(new_text: String) -> void:
	typewriter(new_text) # Replace with function body.
	input_box.clear()
	input_box.release_focus()
	input_box.grab_focus()
	
