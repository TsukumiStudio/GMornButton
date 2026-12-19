extends RefCounted
## Poll once per frame. Restart the delay without synthesizing a press on focus change.
var action: StringName
var delay: float
var interval: float
var _elapsed := 0.0
var _waiting := true

func _init(input_action: StringName, first_delay := 0.4, repeat_interval := 0.12) -> void:
	action = input_action
	delay = maxf(0.0, first_delay)
	interval = maxf(0.0, repeat_interval)

func reset() -> void:
	_elapsed = 0.0
	_waiting = true

func tick(delta: float) -> bool:
	return advance(Input.is_action_just_pressed(action), Input.is_action_pressed(action), delta)

func advance(pressed: bool, held: bool, delta: float) -> bool:
	if pressed or not held:
		reset()
		return pressed
	_elapsed += delta
	if _elapsed <= (delay if _waiting else interval):
		return false
	_elapsed = 0.0
	if _waiting:
		_waiting = false
		return false
	return true
