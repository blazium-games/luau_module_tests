extends AutoworkTest

const PLAYER_PATH := "res://fixtures/scripts/node_lifecycle/PlayerNode.luau"

func test_019_node_lifecycle() -> void:
	if !ClassDB.class_exists("LuauScript"):
		pending("LuauScript not registered yet")
		return

	var script: Resource = ResourceLoader.load(PLAYER_PATH)
	assert_true(script != null, "PlayerNode fixture should load")

	var node: Node = script.new() as Node
	assert_true(node != null, "PlayerNode should instantiate")
	var count_before := get_tree().get_node_count()
	add_child_autofree(node)
	assert_true(node.is_inside_tree() and node.is_node_ready(), "The fixture should enter the tree and become ready")

	# add_child_autofree delivers enter and ready. Only simulate process ticks.
	for _i in 3:
		node.notification(NOTIFICATION_PROCESS)
	assert_eq(get_tree().get_node_count(), count_before + 1, "The fixture should enter the tree exactly once")

	if "enter_tree_called" in node:
		assert_true(node.get("enter_tree_called"), "_enter_tree/_ready should run")
	if "process_ticks" in node:
		assert_true(node.get("process_ticks") > 0, "_process should tick when node is in tree")
