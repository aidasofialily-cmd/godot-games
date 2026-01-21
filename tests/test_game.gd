extends SceneTree

func _init():
	print("Running tests...")
	var main_scene = load("res://Main.tscn")
	if not main_scene:
		print("Failed to load Main.tscn")
		quit(1)
		return

	var main = main_scene.instance()

	# We need to add it to the root to call _ready
	get_root().add_child(main)

	# Verify initial state
	if main.score == 0:
		print("Test Pass: Initial score is 0")
	else:
		print("Test Fail: Initial score is NOT 0")
		quit(1)
		return

	# Simulate collecting coins
	main.collect_coin()
	main.collect_coin()

	if main.score == 20:
		print("Test Pass: Score after 2 coins is 20")
	else:
		print("Test Fail: Score after 2 coins is ", main.score)
		quit(1)
		return

	# Win the game
	main.collect_coin()
	main.collect_coin()
	main.collect_coin()

	if main.game_over:
		print("Test Pass: Game is over after reaching 50 points")
	else:
		print("Test Fail: Game is NOT over after reaching 50 points")
		quit(1)
		return

	print("All tests passed!")
	quit(0)
