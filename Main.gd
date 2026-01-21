extends Node2D

var score = 0
var game_over = false

func _ready():
	print("--- Simple Godot Game ---")
	print("Game initialized.")
	start_game()

func start_game():
	score = 0
	game_over = false
	print("Game started. Score: ", score)

	# Simulate some game events
	spawn_coin()
	spawn_coin()

func spawn_coin():
	if game_over:
		return
	print("A coin appeared!")
	# In a real game, we'd instance a Coin scene here.
	# For headless simulation, we just call collect_coin after a "delay"
	# but since we want to test it, we'll provide a method to call.

func collect_coin():
	if game_over:
		return
	score += 10
	print("Coin collected! Score: ", score)
	if score >= 50:
		win_game()

func win_game():
	game_over = true
	print("Congratulations! You won with score: ", score)
	# Quit after a bit if running headlessly
	# get_tree().quit() # We'll do this in the test runner instead
