extends Node2D

@export var display_debug: bool = false
@export var status_debug: RichTextLabel = null
@export var data_debug: RichTextLabel = null

var nfc: Object = null

func _ready() -> void:
	print("Launching NFC")
	
	if Engine.has_singleton("Godot_NFCTagReader"):
		nfc = Engine.get_singleton("Godot_NFCTagReader")
	
	if not nfc:
		return
		
	nfc.enableNFC()
	nfc.read_tag_data.connect(read_tag_data)
	log_status(nfc.getNFCStatus())
	log_debug("NFC Enabled")
