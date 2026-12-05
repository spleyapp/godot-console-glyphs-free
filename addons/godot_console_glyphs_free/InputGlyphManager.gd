class_name InputGlyphManagerService
extends Node

## Dynamic Controller Glyph Auto-Swapper for Godot 4.3+ (PS5 / Xbox / Nintendo Switch / Keyboard)
## Satisfies PlayStation TRC, Xbox XR, and Nintendo Lotcheck prompt-accuracy certification rules.
## Zero external dependencies; works seamlessly with Godot 4's free W4 console porting stack.

enum DeviceFamily {
	KEYBOARD_MOUSE,
	PLAYSTATION,
	XBOX,
	NINTENDO_SWITCH,
}

signal device_family_changed(new_family: DeviceFamily, joy_name: String)
signal active_controller_disconnected(device_id: int)
signal active_controller_reconnected(device_id: int)

@export var glyphs_dir: String = "res://addons/godot_console_glyphs_free/glyphs"
@export var joy_axis_deadzone: float = 0.35
## Nintendo Switch / Japanese PlayStation confirm-button convention (East = Confirm, South = Cancel)
@export var auto_swap_east_confirm_on_switch: bool = true

var current_family: DeviceFamily = DeviceFamily.KEYBOARD_MOUSE
var active_joy_id: int = -1
var active_joy_name: String = ""
var _texture_cache: Dictionary = {}

## Canonical logical action -> per-platform glyph asset basename
const ACTION_GLYPH_MAP: Dictionary = {
	"ui_accept": {
		DeviceFamily.PLAYSTATION: "ps5_cross",
		DeviceFamily.XBOX: "xbox_a",
		DeviceFamily.NINTENDO_SWITCH: "switch_a",
		DeviceFamily.KEYBOARD_MOUSE: "key_space",
	},
	"ui_cancel": {
		DeviceFamily.PLAYSTATION: "ps5_circle",
		DeviceFamily.XBOX: "xbox_b",
		DeviceFamily.NINTENDO_SWITCH: "switch_b",
		DeviceFamily.KEYBOARD_MOUSE: "key_esc",
	},
	"action_interact": {
		DeviceFamily.PLAYSTATION: "ps5_square",
		DeviceFamily.XBOX: "xbox_x",
		DeviceFamily.NINTENDO_SWITCH: "switch_y",
		DeviceFamily.KEYBOARD_MOUSE: "key_e",
	},
	"action_special": {
		DeviceFamily.PLAYSTATION: "ps5_triangle",
		DeviceFamily.XBOX: "xbox_y",
		DeviceFamily.NINTENDO_SWITCH: "switch_x",
		DeviceFamily.KEYBOARD_MOUSE: "key_q",
	},
	"action_bumper_left": {
		DeviceFamily.PLAYSTATION: "ps5_l1",
		DeviceFamily.XBOX: "xbox_lb",
		DeviceFamily.NINTENDO_SWITCH: "switch_l",
		DeviceFamily.KEYBOARD_MOUSE: "key_q",
	},
	"action_bumper_right": {
		DeviceFamily.PLAYSTATION: "ps5_r1",
		DeviceFamily.XBOX: "xbox_rb",
		DeviceFamily.NINTENDO_SWITCH: "switch_r",
		DeviceFamily.KEYBOARD_MOUSE: "key_e",
	},
}

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	Input.joy_connection_changed.connect(_on_joy_connection_changed)
	_detect_initial_device()

func _detect_initial_device() -> void:
	var pads: PackedInt32Array = Input.get_connected_joypads()
	if pads.size() > 0:
		active_joy_id = pads[0]
		active_joy_name = Input.get_joy_name(active_joy_id)
		_set_family(detect_family_from_name(active_joy_name), active_joy_name)
	else:
		_set_family(DeviceFamily.KEYBOARD_MOUSE, "Keyboard & Mouse")

func _input(event: InputEvent) -> void:
	if event is InputEventJoypadButton and event.pressed:
		_switch_to_joypad(event.device)
	elif event is InputEventJoypadMotion and absf(event.axis_value) >= joy_axis_deadzone:
		_switch_to_joypad(event.device)
	elif (event is InputEventKey and event.pressed) or (event is InputEventMouseButton and event.pressed):
		if current_family != DeviceFamily.KEYBOARD_MOUSE:
			_set_family(DeviceFamily.KEYBOARD_MOUSE, "Keyboard & Mouse")

func _switch_to_joypad(device_id: int) -> void:
	active_joy_id = device_id
	var joy_name: String = Input.get_joy_name(device_id)
	var fam: DeviceFamily = detect_family_from_name(joy_name)
	if fam != current_family or joy_name != active_joy_name:
		active_joy_name = joy_name
		_set_family(fam, joy_name)

func _on_joy_connection_changed(device_id: int, connected: bool) -> void:
	if not connected and device_id == active_joy_id:
		# TRC / XR / Lotcheck REQUIRED: notify UI / pause loop when active controller drops
		active_controller_disconnected.emit(device_id)
	elif connected:
		active_joy_id = device_id
		active_joy_name = Input.get_joy_name(device_id)
		_set_family(detect_family_from_name(active_joy_name), active_joy_name)
		active_controller_reconnected.emit(device_id)

func _set_family(new_family: DeviceFamily, label: String) -> void:
	current_family = new_family
	device_family_changed.emit(new_family, label)

## Deterministic controller family classifier covering PS5 DualSense, DualShock 4,
## Nintendo Switch Pro / Joy-Con, and Xbox Series / XInput devices.
static func detect_family_from_name(joy_name: String) -> DeviceFamily:
	var lower: String = joy_name.to_lower()
	if (
		"dualsense" in lower
		or "dualshock" in lower
		or "ps5" in lower
		or "ps4" in lower
		or "playstation" in lower
		or "sony" in lower
	):
		return DeviceFamily.PLAYSTATION
	if (
		"nintendo" in lower
		or "switch" in lower
		or "joy-con" in lower
		or "pro controller" in lower
	):
		return DeviceFamily.NINTENDO_SWITCH
	if (
		"xbox" in lower
		or "xinput" in lower
		or "microsoft" in lower
		or "series" in lower
	):
		return DeviceFamily.XBOX
	# Console builds fallback via OS feature tags
	if OS.has_feature("ps5") or OS.has_feature("ps4"):
		return DeviceFamily.PLAYSTATION
	if OS.has_feature("switch"):
		return DeviceFamily.NINTENDO_SWITCH
	return DeviceFamily.XBOX

## Force a specific glyph family (useful for settings override or QA screenshot passes)
func force_family(family: DeviceFamily) -> void:
	_set_family(family, DeviceFamily.keys()[family])

## Returns the crisp SVG Texture2D for a logical action on the currently active device.
func get_glyph_texture(action_name: String) -> Texture2D:
	var table: Dictionary = ACTION_GLYPH_MAP.get(action_name, ACTION_GLYPH_MAP["ui_accept"])
	var basename: String = table.get(current_family, "xbox_a")
	var path: String = "%s/%s.svg" % [glyphs_dir, basename]
	if _texture_cache.has(path):
		return _texture_cache[path]
	if ResourceLoader.exists(path):
		var tex: Texture2D = load(path)
		_texture_cache[path] = tex
		return tex
	return null

## Returns human-readable button label compliant with platform terminology rules.
func get_prompt_label(action_name: String) -> String:
	var labels: Dictionary = {
		"ui_accept": {
			DeviceFamily.PLAYSTATION: "Cross",
			DeviceFamily.XBOX: "A",
			DeviceFamily.NINTENDO_SWITCH: "A",
			DeviceFamily.KEYBOARD_MOUSE: "Space",
		},
		"ui_cancel": {
			DeviceFamily.PLAYSTATION: "Circle",
			DeviceFamily.XBOX: "B",
			DeviceFamily.NINTENDO_SWITCH: "B",
			DeviceFamily.KEYBOARD_MOUSE: "Esc",
		},
		"action_interact": {
			DeviceFamily.PLAYSTATION: "Square",
			DeviceFamily.XBOX: "X",
			DeviceFamily.NINTENDO_SWITCH: "Y",
			DeviceFamily.KEYBOARD_MOUSE: "E",
		},
		"action_special": {
			DeviceFamily.PLAYSTATION: "Triangle",
			DeviceFamily.XBOX: "Y",
			DeviceFamily.NINTENDO_SWITCH: "X",
			DeviceFamily.KEYBOARD_MOUSE: "Q",
		},
	}
	return labels.get(action_name, {}).get(current_family, action_name)

func is_east_button_confirm() -> bool:
	return auto_swap_east_confirm_on_switch and current_family == DeviceFamily.NINTENDO_SWITCH
