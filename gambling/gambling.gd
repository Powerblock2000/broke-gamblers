extends Control

@onready var money: Label = %Money
@onready var current_goal_label: Label = %CurrentGoalLabel
@onready var odds: Label = %Odds
@onready var odds_changer: HSlider = %OddsChanger
@onready var odds_changer_lock: TextureRect = %OddsChangerLock
@onready var money_in: Label = %MoneyIn
@onready var money_in_slide: HSlider = %MoneyInSlide

var changing_money_in : bool = false
func _ready() -> void:
	GambleManager.money_changed.connect(_update_money_label)
	GambleManager.goal_completed.connect(_goal_complete)
	
	money_in_slide.drag_started.connect(func(): changing_money_in = true)
	money_in_slide.drag_ended.connect(func(_val): changing_money_in = false)

func _process(_delta: float) -> void:
	money_in_slide.max_value = GambleManager.money
	if changing_money_in:
		money_in.text = "Money in: $%s" % money_in_slide.value
		GambleManager.current_bet = money_in_slide.value

func _goal_complete(_current_goal_name : String) -> void:
	current_goal_label.text += " COMPLETE!"
	var new_goal_data : Array = await GambleManager.goal_changed
	await get_tree().create_timer(3).timeout
	
	current_goal_label.text = new_goal_data[0]

func _update_money_label(_net_change) -> void:
	print("mon")
	await get_tree().process_frame
	money.text = "$%s" % GambleManager.money

func _on_button_pressed() -> void:
	GambleManager.init_gamble(5, 10)
