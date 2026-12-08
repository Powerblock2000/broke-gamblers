extends Window
@onready var spin: Button = $Control/PanelContainer/MarginContainer/VBoxContainer/Spin

@onready var num_1: Label = $Control/PanelContainer/MarginContainer/VBoxContainer/HBoxContainer/Num1
@onready var num_2: Label = $Control/PanelContainer/MarginContainer/VBoxContainer/HBoxContainer/Num2
@onready var num_3: Label = $Control/PanelContainer/MarginContainer/VBoxContainer/HBoxContainer/Num3

@export var base_odds : int = 10

func _ready() -> void:
	spin.pressed.connect(_spin)

func _spin() -> void:
	var num : int = GambleManager.random.randi_range(1, 100)
	if GambleManager.init_gamble(base_odds * GambleManager.current_risk, GambleManager.current_bet) == true:
		num_1.text = str(num)
		num_2.text = str(num)
		num_3.text = str(num)
	else:
		var rand : int = GambleManager.random.randi_range(1, 3)
		
		num_1.text = str(abs(num + GambleManager.random.randi_range(-100, 100)))
		num_2.text = str(abs(num + GambleManager.random.randi_range(-100, 100)))
		num_3.text = str(abs(num + GambleManager.random.randi_range(-100, 100)))
		
		if rand == 1:
			num_1.text = str(num + GambleManager.random.randi_range(1, 100))
		elif rand == 2:
			num_2.text = str(num + GambleManager.random.randi_range(1, 100))
		else:
			num_3.text = str(num + GambleManager.random.randi_range(1, 100))
