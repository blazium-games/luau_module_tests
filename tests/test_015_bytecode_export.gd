extends AutoworkTest

const SOURCE_FIXTURE := "res://fixtures/scripts/table_dsl/TableDslNode.luau"


func test_015_bytecode_export() -> void:
	if not ClassDB.class_exists("LuauScript"):
		pending("LuauScript not registered yet")
		return

	# Checked-in bytecode belongs to a different compiler version. Exercise the
	# running editor's compiler and loader together without changing the project.
	var source := FileAccess.get_file_as_string(SOURCE_FIXTURE)
	assert_false(source.is_empty(), "Source fixture should exist")
	var bytecode: PackedByteArray = Luau.compile(source, null)
	assert_true(bytecode.size() > 0, "Source fixture should compile to non-empty bytecode")
	var path := "user://TableDslNode-%s.luauc" % Time.get_ticks_usec()
	var file := FileAccess.open(path, FileAccess.WRITE)
	assert_not_null(file, "Temporary bytecode fixture should be writable")
	if file == null:
		return
	file.store_buffer(bytecode)
	file.close()
	var script := ResourceLoader.load(path) as Script
	DirAccess.remove_absolute(ProjectSettings.globalize_path(path))
	assert_not_null(script, "Compiled sidecar should load as a script")
	if script == null:
		return
	assert_true(script.can_instantiate(), "Compiled sidecar should be instantiable")
	var instance := Node.new()
	instance.set_script(script)
	add_child_autofree(instance)
	assert_eq(instance.get("speed"), 42, "Bytecode fixture should initialize its exported property")
