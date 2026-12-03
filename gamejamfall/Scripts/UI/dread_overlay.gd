extends ColorRect
## Dread overlay (Shaders/dread.gdshader): as GameState.dread() rises late in a run, the
## screen drains of colour, darkens a little, and the edges close in. Main adds it on a
## CanvasLayer above the game (below the static and the fades). Changes fade over a few
## seconds, so a new day eases in rather than snapping.

const FADE_PER_SECOND := 0.1

var _amount := -1.0


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	var mat := ShaderMaterial.new()
	mat.shader = preload("res://Shaders/dread.gdshader")
	material = mat


func _process(delta: float) -> void:
	var target := GameState.dread()
	_amount = target if _amount < 0.0 else move_toward(_amount, target, FADE_PER_SECOND * delta)
	(material as ShaderMaterial).set_shader_parameter("amount", _amount)
	visible = _amount > 0.001
