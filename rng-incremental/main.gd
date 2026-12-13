extends Control

var roll_count = 0
var temporary_rarity = "Common"
var rarity_options = ["Common", "Uncommon", "Bronze", "Silver", "Rare", "Sapphire", "Ruby", "Epic", "Emerald", "Quartz", "Legendary", "Diamond", "Mythical", "Divine", "Malachite", "Secret", "Galactic", "Transcendent", "Zenith", "Infinity"]
var final_rarity = "Common"
var animation_count = 0
var is_spinning = false
var yen = 0
var income_level = 0
var income_cost = 300
var income_multiplier = 1.0
var income_cost_display = ""
var luck_level = 0
var luck_cost = 500
var luck_cost_display = ""
var spin_elapsed = 0.0
var spin_duration = 3.0
var reel_start_y = 0.0
var reel_distance = 0.0
var speed_level = 0
var speed_cost = 200
var speed_cost_display = ""
func _on_button_pressed() -> void:
	if is_spinning == true:
		return
	$ClickSound.play()
	var roll = randi_range(1, 100000)
	var rarity = "Common"
	roll_count += 1
	animation_count = 0
	spin_elapsed = 0.0
	$GameLayout/Rolling/VBoxContainer/ReelWindow/ReelMover.position.y = 0
	reel_start_y = $GameLayout/Rolling/VBoxContainer/ReelWindow/ReelMover.position.y
	$RollTimer.wait_time = 0.1
	is_spinning = true
	if luck_level == 1:
		if roll <= 41676:
			rarity = "Common"
		elif roll <= 62526:
			rarity = "Uncommon"
		elif roll <= 72571:
			rarity = "Bronze"
		elif roll <= 76821:
			rarity = "Silver"
		elif roll <= 79488:
			rarity = "Rare"
		elif roll <= 81321:
			rarity = "Sapphire"
		elif roll <= 82821:
			rarity = "Ruby"
		elif roll <= 84321:
			rarity = "Epic"
		elif roll <= 89738:
			rarity = "Emerald"
		elif roll <= 93321:
			rarity = "Quartz"
		elif roll <= 95448:
			rarity = "Legendary"
		elif roll <= 96864:
			rarity = "Diamond"
		elif roll <= 97914:
			rarity = "Mythical"
		elif roll <= 98610:
			rarity = "Divine"
		elif roll <= 99127:
			rarity = "Malachite"
		elif roll <= 99469:
			rarity = "Secret"
		elif roll <= 99723:
			rarity = "Galactic"
		elif roll <= 99892:
			rarity = "Transcendent"
		elif roll <= 99994:
			rarity = "Zenith"
		else:
			rarity = "Infinity"
	elif luck_level == 2:
		if roll <= 33353:
			rarity = "Common"
		elif roll <= 50053:
			rarity = "Uncommon"
		elif roll <= 58129:
			rarity = "Bronze"
		elif roll <= 61629:
			rarity = "Silver"
		elif roll <= 63962:
			rarity = "Rare"
		elif roll <= 65829:
			rarity = "Sapphire"
		elif roll <= 67629:
			rarity = "Ruby"
		elif roll <= 69829:
			rarity = "Epic"
		elif roll <= 80163:
			rarity = "Emerald"
		elif roll <= 87030:
			rarity = "Quartz"
		elif roll <= 91135:
			rarity = "Legendary"
		elif roll <= 93867:
			rarity = "Diamond"
		elif roll <= 95907:
			rarity = "Mythical"
		elif roll <= 97264:
			rarity = "Divine"
		elif roll <= 98277:
			rarity = "Malachite"
		elif roll <= 98950:
			rarity = "Secret"
		elif roll <= 99453:
			rarity = "Galactic"
		elif roll <= 99788:
			rarity = "Transcendent"
		elif roll <= 99989:
			rarity = "Zenith"
		else:
			rarity = "Infinity"
	elif luck_level == 3:
		if roll <= 25030:
			rarity = "Common"
		elif roll <= 37580:
			rarity = "Uncommon"
		elif roll <= 43687:
			rarity = "Bronze"
		elif roll <= 46437:
			rarity = "Silver"
		elif roll <= 48437:
			rarity = "Rare"
		elif roll <= 50337:
			rarity = "Sapphire"
		elif roll <= 52437:
			rarity = "Ruby"
		elif roll <= 55337:
			rarity = "Epic"
		elif roll <= 70587:
			rarity = "Emerald"
		elif roll <= 80737:
			rarity = "Quartz"
		elif roll <= 86819:
			rarity = "Legendary"
		elif roll <= 90867:
			rarity = "Diamond"
		elif roll <= 93897:
			rarity = "Mythical"
		elif roll <= 95915:
			rarity = "Divine"
		elif roll <= 97425:
			rarity = "Malachite"
		elif roll <= 98430:
			rarity = "Secret"
		elif roll <= 99183:
			rarity = "Galactic"
		elif roll <= 99684:
			rarity = "Transcendent"
		elif roll <= 99985:
			rarity = "Zenith"
		else:
			rarity = "Infinity"
	elif luck_level == 4:
		if roll <= 16706:
			rarity = "Common"
		elif roll <= 25106:
			rarity = "Uncommon"
		elif roll <= 29244:
			rarity = "Bronze"
		elif roll <= 31244:
			rarity = "Silver"
		elif roll <= 32911:
			rarity = "Rare"
		elif roll <= 34844:
			rarity = "Sapphire"
		elif roll <= 37244:
			rarity = "Ruby"
		elif roll <= 40844:
			rarity = "Epic"
		elif roll <= 61011:
			rarity = "Emerald"
		elif roll <= 74444:
			rarity = "Quartz"
		elif roll <= 82503:
			rarity = "Legendary"
		elif roll <= 87867:
			rarity = "Diamond"
		elif roll <= 91887:
			rarity = "Mythical"
		elif roll <= 94565:
			rarity = "Divine"
		elif roll <= 96572:
			rarity = "Malachite"
		elif roll <= 97909:
			rarity = "Secret"
		elif roll <= 98911:
			rarity = "Galactic"
		elif roll <= 99579:
			rarity = "Transcendent"
		elif roll <= 99980:
			rarity = "Zenith"
		else:
			rarity = "Infinity"
	elif luck_level == 5:
		if roll <= 8384:
			rarity = "Common"
		elif roll <= 12634:
			rarity = "Uncommon"
		elif roll <= 14803:
			rarity = "Bronze"
		elif roll <= 16053:
			rarity = "Silver"
		elif roll <= 17386:
			rarity = "Rare"
		elif roll <= 19353:
			rarity = "Sapphire"
		elif roll <= 22053:
			rarity = "Ruby"
		elif roll <= 26353:
			rarity = "Epic"
		elif roll <= 51436:
			rarity = "Emerald"
		elif roll <= 68153:
			rarity = "Quartz"
		elif roll <= 78190:
			rarity = "Legendary"
		elif roll <= 84870:
			rarity = "Diamond"
		elif roll <= 89880:
			rarity = "Mythical"
		elif roll <= 93219:
			rarity = "Divine"
		elif roll <= 95722:
			rarity = "Malachite"
		elif roll <= 97390:
			rarity = "Secret"
		elif roll <= 98641:
			rarity = "Galactic"
		elif roll <= 99475:
			rarity = "Transcendent"
		elif roll <= 99975:
			rarity = "Zenith"
		else:
			rarity = "Infinity"
	elif luck_level == 6:
		if roll <= 60:
			rarity = "Common"
		elif roll <= 160:
			rarity = "Uncommon"
		elif roll <= 360:
			rarity = "Bronze"
		elif roll <= 860:
			rarity = "Silver"
		elif roll <= 1860:
			rarity = "Rare"
		elif roll <= 3860:
			rarity = "Sapphire"
		elif roll <= 6860:
			rarity = "Ruby"
		elif roll <= 11860:
			rarity = "Epic"
		elif roll <= 41860:
			rarity = "Emerald"
		elif roll <= 61860:
			rarity = "Quartz"
		elif roll <= 73874:
			rarity = "Legendary"
		elif roll <= 81870:
			rarity = "Diamond"
		elif roll <= 87870:
			rarity = "Mythical"
		elif roll <= 91870:
			rarity = "Divine"
		elif roll <= 94870:
			rarity = "Malachite"
		elif roll <= 96870:
			rarity = "Secret"
		elif roll <= 98370:
			rarity = "Galactic"
		elif roll <= 99370:
			rarity = "Transcendent"
		elif roll <= 99970:
			rarity = "Zenith"
		else:
			rarity = "Infinity"
	else:
		if roll <= 50000:
			rarity = "Common"
		elif roll <= 75000:
			rarity = "Uncommon"
		elif roll <= 87014:
			rarity = "Bronze"
		elif roll <= 92014:
			rarity = "Silver"
		elif roll <= 95014:
			rarity = "Rare"
		elif roll <= 96814:
			rarity = "Sapphire"
		elif roll <= 98014:
			rarity = "Ruby"
		elif roll <= 98814:
			rarity = "Epic"
		elif roll <= 99314:
			rarity = "Emerald"
		elif roll <= 99614:
			rarity = "Quartz"
		elif roll <= 99764:
			rarity = "Legendary"
		elif roll <= 99864:
			rarity = "Diamond"
		elif roll <= 99924:
			rarity = "Mythical"
		elif roll <= 99959:
			rarity = "Divine"
		elif roll <= 99979:
			rarity = "Malachite"
		elif roll <= 99989:
			rarity = "Secret"
		elif roll <= 99994:
			rarity = "Galactic"
		elif roll <= 99997:
			rarity = "Transcendent"
		elif roll <= 99999:
			rarity = "Zenith"
		else:
			rarity = "Infinity"
	final_rarity = rarity
	var final_index = rarity_options.find(final_rarity)
	reel_distance = -((40 + final_index) * 110 + 5)
	$GameLayout/Rolling/VBoxContainer/RollNumberLabel.text = str(roll_count)


func _on_roll_timer_timeout() -> void:
	animation_count += 1
	if animation_count < 4:
		$RollTimer.wait_time = 0.1
	elif animation_count < 7:
		$RollTimer.wait_time = 0.3
	else:
		$RollTimer.wait_time = 0.7
	temporary_rarity = rarity_options.pick_random()
	$GameLayout/Rolling/VBoxContainer/ReelWindow/ReelMover/RarityReel/RarityLabel.text = temporary_rarity
	update_rarity_color(temporary_rarity)
	$RollTimer.start()


func update_rarity_color(rarity_name: String):
	if rarity_name == "Common":
		$GameLayout/Rolling/VBoxContainer/ReelWindow/ReelMover/RarityReel/RarityLabel.add_theme_color_override("font_color", Color("#B8B8B8"))
	if rarity_name == "Uncommon":
		$GameLayout/Rolling/VBoxContainer/ReelWindow/ReelMover/RarityReel/RarityLabel.add_theme_color_override("font_color", Color("#45B85A"))
	if rarity_name == "Bronze":
		$GameLayout/Rolling/VBoxContainer/ReelWindow/ReelMover/RarityReel/RarityLabel.add_theme_color_override("font_color", Color("#CD7F32"))
	if rarity_name == "Silver":
		$GameLayout/Rolling/VBoxContainer/ReelWindow/ReelMover/RarityReel/RarityLabel.add_theme_color_override("font_color", Color("#C0C0C0"))
	if rarity_name == "Rare":
		$GameLayout/Rolling/VBoxContainer/ReelWindow/ReelMover/RarityReel/RarityLabel.add_theme_color_override("font_color", Color("#3989E8"))
	if rarity_name == "Sapphire":
		$GameLayout/Rolling/VBoxContainer/ReelWindow/ReelMover/RarityReel/RarityLabel.add_theme_color_override("font_color", Color("#0F52BA"))
	if rarity_name == "Ruby":
		$GameLayout/Rolling/VBoxContainer/ReelWindow/ReelMover/RarityReel/RarityLabel.add_theme_color_override("font_color", Color("#E0115F"))
	if rarity_name == "Epic":
		$GameLayout/Rolling/VBoxContainer/ReelWindow/ReelMover/RarityReel/RarityLabel.add_theme_color_override("font_color", Color("#A34DE0"))
	if rarity_name == "Emerald":
		$GameLayout/Rolling/VBoxContainer/ReelWindow/ReelMover/RarityReel/RarityLabel.add_theme_color_override("font_color", Color("#50C878"))
	if rarity_name == "Quartz":
		$GameLayout/Rolling/VBoxContainer/ReelWindow/ReelMover/RarityReel/RarityLabel.add_theme_color_override("font_color", Color("#D8BFD8"))
	if rarity_name == "Legendary":
		$GameLayout/Rolling/VBoxContainer/ReelWindow/ReelMover/RarityReel/RarityLabel.add_theme_color_override("font_color", Color("#F2B72B"))
	if rarity_name == "Diamond":
		$GameLayout/Rolling/VBoxContainer/ReelWindow/ReelMover/RarityReel/RarityLabel.add_theme_color_override("font_color", Color("#B9F2FF"))
	if rarity_name == "Mythical":
		$GameLayout/Rolling/VBoxContainer/ReelWindow/ReelMover/RarityReel/RarityLabel.add_theme_color_override("font_color", Color("#C77DFF"))
	if rarity_name == "Divine":
		$GameLayout/Rolling/VBoxContainer/ReelWindow/ReelMover/RarityReel/RarityLabel.add_theme_color_override("font_color", Color("#FFF1A8"))
	if rarity_name == "Malachite":
		$GameLayout/Rolling/VBoxContainer/ReelWindow/ReelMover/RarityReel/RarityLabel.add_theme_color_override("font_color", Color("#0BDA51"))
	if rarity_name == "Secret":
		$GameLayout/Rolling/VBoxContainer/ReelWindow/ReelMover/RarityReel/RarityLabel.add_theme_color_override("font_color", Color("#34304A"))
	if rarity_name == "Galactic":
		$GameLayout/Rolling/VBoxContainer/ReelWindow/ReelMover/RarityReel/RarityLabel.add_theme_color_override("font_color", Color("#702963"))
	if rarity_name == "Transcendent":
		$GameLayout/Rolling/VBoxContainer/ReelWindow/ReelMover/RarityReel/RarityLabel.add_theme_color_override("font_color", Color("#00CED1"))
	if rarity_name == "Zenith":
		$GameLayout/Rolling/VBoxContainer/ReelWindow/ReelMover/RarityReel/RarityLabel.add_theme_color_override("font_color", Color("#FF4FD8"))
	if rarity_name == "Infinity":
		$GameLayout/Rolling/VBoxContainer/ReelWindow/ReelMover/RarityReel/RarityLabel.add_theme_color_override("font_color", Color("#FFFFFF"))


func _ready() -> void:
	$GameLayout/Rolling/VBoxContainer/YenLabel.text = "$" + format_yen(yen)


func _on_income_buy_button_pressed() -> void:
	if income_level == 6:
		return
	$ClickSound.play()
	if yen >= income_cost:
		yen -= income_cost
		income_level += 1
		income_multiplier += 1
		income_cost *= 20
		if income_cost >= 1000000000:
			@warning_ignore("integer_division")
			income_cost_display = income_cost/1000000000
			income_cost_display = str(income_cost_display) + "B"
		elif income_cost >= 1000000:
			@warning_ignore("integer_division")
			income_cost_display = income_cost/1000000
			income_cost_display = str(income_cost_display) + "M"
		elif income_cost >= 1000:
			@warning_ignore("integer_division")
			income_cost_display = income_cost/1000
			income_cost_display = str(income_cost_display) + "K"
		$GameLayout/Rolling/VBoxContainer/YenLabel.text = "$" + format_yen(yen)
		if income_level == 6:
			$GameLayout/Rolling/UpgradesPanel/UpgradesLayout/IncomeUpgradePanel/IncomeUpgradeRow/IncomeLevelLabel.text = "Level: MAX"
			$GameLayout/Rolling/UpgradesPanel/UpgradesLayout/IncomeUpgradePanel/IncomeUpgradeRow/IncomeCostLabel.visible = false
			return
		else:
			$GameLayout/Rolling/UpgradesPanel/UpgradesLayout/IncomeUpgradePanel/IncomeUpgradeRow/IncomeLevelLabel.text = "Level: " + str(income_level)
			$GameLayout/Rolling/UpgradesPanel/UpgradesLayout/IncomeUpgradePanel/IncomeUpgradeRow/IncomeCostLabel.visible = true
			$GameLayout/Rolling/UpgradesPanel/UpgradesLayout/IncomeUpgradePanel/IncomeUpgradeRow/IncomeCostLabel.text = "$" + str(income_cost_display)


func _on_luck_buy_button_pressed() -> void:
	if luck_level == 6:
		return
	$ClickSound.play()
	if yen >= luck_cost:
		yen -= luck_cost
		luck_level += 1
		luck_cost *= 20
		if luck_cost >= 1000000000:
			@warning_ignore("integer_division")
			luck_cost_display = luck_cost/1000000000
			luck_cost_display = str(luck_cost_display) + "B"
		elif luck_cost >= 1000000:
			@warning_ignore("integer_division")
			luck_cost_display = luck_cost/1000000
			luck_cost_display = str(luck_cost_display) + "M"
		elif luck_cost >= 1000:
			@warning_ignore("integer_division")
			luck_cost_display = luck_cost/1000
			luck_cost_display = str(luck_cost_display) + "K"
		$GameLayout/Rolling/VBoxContainer/YenLabel.text = "$" + format_yen(yen)
		if luck_level == 6:
			$GameLayout/Rolling/UpgradesPanel/UpgradesLayout/LuckUpgradePanel/LuckUpgradeRow/LuckLevelLabel.text = "Level: MAX"
			$GameLayout/Rolling/UpgradesPanel/UpgradesLayout/LuckUpgradePanel/LuckUpgradeRow/LuckCostLabel.visible = false
			return
		else:
			$GameLayout/Rolling/UpgradesPanel/UpgradesLayout/LuckUpgradePanel/LuckUpgradeRow/LuckLevelLabel.text = "Level: " + str(luck_level)
			$GameLayout/Rolling/UpgradesPanel/UpgradesLayout/LuckUpgradePanel/LuckUpgradeRow/LuckCostLabel.visible = true
			$GameLayout/Rolling/UpgradesPanel/UpgradesLayout/LuckUpgradePanel/LuckUpgradeRow/LuckCostLabel.text = "$" + str(luck_cost_display)
func _process(delta) -> void:
	if is_spinning == true:
		spin_elapsed += delta
		var progress = clampf(spin_elapsed/spin_duration, 0.0, 1.0)
		var eased_progress = (1 - cos(progress * PI))/2
		var new_y = reel_start_y + reel_distance * eased_progress
		$GameLayout/Rolling/VBoxContainer/ReelWindow/ReelMover.position.y = new_y
		if spin_elapsed >= spin_duration:
			$GameLayout/Rolling/VBoxContainer/ReelWindow/ReelMover.position.y = reel_start_y + reel_distance
			var yen_earned = 0
			if final_rarity == "Common":
				yen_earned += 100
			elif final_rarity == "Uncommon":
				yen_earned += 200
			elif final_rarity == "Bronze":
				yen_earned += 400
			elif final_rarity == "Silver":
				yen_earned += 800
			elif final_rarity == "Rare":
				yen_earned += 1500
			elif final_rarity == "Sapphire":
				yen_earned += 3000
			elif final_rarity == "Ruby":
				yen_earned += 6000
			elif final_rarity == "Epic":
				yen_earned += 12000
			elif final_rarity == "Emerald":
				yen_earned += 25000
			elif final_rarity == "Quartz":
				yen_earned += 50000
			elif final_rarity == "Legendary":
				yen_earned += 100000
			elif final_rarity == "Diamond":
				yen_earned += 200000
			elif final_rarity == "Mythical":
				yen_earned += 400000
			elif final_rarity == "Divine":
				yen_earned += 800000
			elif final_rarity == "Malachite":
				yen_earned += 1500000
			elif final_rarity == "Secret":
				yen_earned += 3000000
			elif final_rarity == "Galactic":
				yen_earned += 6000000
			elif final_rarity == "Transcendent":
				yen_earned += 12000000
			elif final_rarity == "Zenith":
				yen_earned += 30000000
			else:
				yen_earned += 100000000
			update_rarity_color(final_rarity)
			yen_earned = roundi(yen_earned * income_multiplier)
			yen += yen_earned
			$GameLayout/Rolling/VBoxContainer/YenLabel.text = "$" + format_yen(yen)
			is_spinning = false
			


func _on_roll_speed_buy_button_pressed() -> void:
	if speed_level == 6:
		return
	$ClickSound.play()
	if yen >= speed_cost:
		yen -= speed_cost
		speed_level += 1
		spin_duration -= 0.416666666666666666666667
		speed_cost *= 20
		if speed_cost >= 1000000000:
			@warning_ignore("integer_division")
			speed_cost_display = speed_cost/1000000000
			speed_cost_display = str(speed_cost_display) + "B"
		elif speed_cost >= 1000000:
			@warning_ignore("integer_division")
			speed_cost_display = speed_cost/1000000
			speed_cost_display = str(speed_cost_display) + "M"
		elif speed_cost >= 1000:
			@warning_ignore("integer_division")
			speed_cost_display = speed_cost/1000
			speed_cost_display = str(speed_cost_display) + "K"
		$GameLayout/Rolling/VBoxContainer/YenLabel.text = "$" + format_yen(yen)
		if speed_level == 6:
			$GameLayout/Rolling/UpgradesPanel/UpgradesLayout/RollSpeedUpgradePanel/RollSpeedUpgradeRow/RollSpeedLevelLabel.text = "Level: MAX"
			$GameLayout/Rolling/UpgradesPanel/UpgradesLayout/RollSpeedUpgradePanel/RollSpeedUpgradeRow/RollSpeedCostLabel.visible = false
			return
		else:
			$GameLayout/Rolling/UpgradesPanel/UpgradesLayout/RollSpeedUpgradePanel/RollSpeedUpgradeRow/RollSpeedLevelLabel.text = "Level: " + str(speed_level)
			$GameLayout/Rolling/UpgradesPanel/UpgradesLayout/RollSpeedUpgradePanel/RollSpeedUpgradeRow/RollSpeedCostLabel.visible = true
			$GameLayout/Rolling/UpgradesPanel/UpgradesLayout/RollSpeedUpgradePanel/RollSpeedUpgradeRow/RollSpeedCostLabel.text = "$" + str(speed_cost_display)
func format_yen(yen_display: int) -> String:
	var formatted_yen: String

	if yen_display >= 1000000000000:
		formatted_yen = str(float(yen_display) / 1000000000000) + "T"
	elif yen_display >= 1000000000:
		formatted_yen = str(float(yen_display) / 1000000000) + "B"
	elif yen_display >= 1000000:
		formatted_yen = str(float(yen_display) / 1000000) + "M"
	elif yen_display >= 1000:
		formatted_yen = str(float(yen_display) / 1000) + "K"
	else:
		formatted_yen = str(yen_display)

	return formatted_yen
		
