extends Control

@onready var money: Label = %Money

func _ready() -> void:
	GambleManager.money_changed.connect(_update_money_label)

func _update_money_label(_net_change) -> void:
	await get_tree().process_frame
	money.text = "$%s" % GambleManager.money

func _on_button_pressed() -> void:
	GambleManager.init_gamble(5, 10)
