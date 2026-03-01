extends Node2D

@onready var trect: TextureRect = $Slot1
@onready var berries: Texture = preload("res://ART/INGREDIENTS/BelladonnaBerries.PNG")
@onready var cinnamon: Texture = preload("res://ART/INGREDIENTS/EmberCinnamons.PNG")
@onready var stardust: Texture = preload("res://ART/INGREDIENTS/Stardust.PNG")
@onready var starmetal: Texture = preload("res://ART/INGREDIENTS/StarMetal.PNG")
@onready var ivy: Texture = preload("res://ART/INGREDIENTS/ClingingIvy.PNG")

#flagss
var purple_collected = false
var blue_collected = false
var orange_collected = false
var yellow_collected = false


func _ready() -> void:
	$PurplePotion.visible = false
	$BluePotion.visible = false
	$YellowPotion.visible = false
	$OrangePotion.visible = false


func _process(_delta: float) -> void:
	
	# Purple Recipe
	if !purple_collected and \
	$Slot1.texture == berries and \
	$Slot2.texture == cinnamon and \
	$Slot3.texture == stardust and \
	$Slot4.texture == starmetal:
		$PurplePotion.visible = true

	# Blue Recipe
	if !blue_collected and \
	$Slot1.texture == ivy and \
	$Slot2.texture == cinnamon and \
	$Slot3.texture == stardust and \
	$Slot4.texture == starmetal:
		$BluePotion.visible = true

	# Yellow Recipe
	if !yellow_collected and \
	$Slot1.texture == cinnamon and \
	$Slot2.texture == starmetal and \
	$Slot3.texture == ivy and \
	$Slot4.texture == berries:
		$YellowPotion.visible = true
	
	# Orange Recipe
	if !orange_collected and \
	$Slot1.texture == stardust and \
	$Slot2.texture == berries and \
	$Slot3.texture == cinnamon and \
	$Slot4.texture == ivy:
		$OrangePotion.visible = true
#-----------------------------------------
func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://SCENES/Caves.tscn")

func _on_menu_back_pressed() -> void:
	get_tree().change_scene_to_file("res://SCENES/Menu.tscn")

#-----------------------------------------


func _on_purple_potion_pressed() -> void:
	$PurplePotion.visible = false
	purple_collected = true
	print("you have hidden Purple Potion")

func _on_blue_potion_pressed() -> void:
	$BluePotion.visible = false
	blue_collected = true
	print("you have hidden Blue Potion")
	
func _on_orange_potion_pressed() -> void:
	$OrangePotion.visible = false
	orange_collected = true
	print("you have hidden Orange Potion")

func _on_yellow_potion_pressed() -> void:
	$YellowPotion.visible = false
	yellow_collected = true
	print("you have hidden Yellow Potion")
