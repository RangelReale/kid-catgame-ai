class_name InfoPanel
extends Control

## The privacy policy and the license of Godot, for the grown-ups. It opens
## over the title screen and has no links, so a child does not leave the game.

@onready var _privacy_web: Label = $Margin/Rows/Scroll/Texts/PrivacyWeb
@onready var _license: Label = $Margin/Rows/Scroll/Texts/License
@onready var _scroll: ScrollContainer = $Margin/Rows/Scroll
@onready var _close: Button = $Margin/Rows/Close


func _ready() -> void:
	hide()
	# Only the page that shows the web version counts visits.
	_privacy_web.visible = OS.has_feature("web")
	_license.text = Engine.get_license_text()
	_close.pressed.connect(hide)


func open() -> void:
	_scroll.scroll_vertical = 0
	show()
