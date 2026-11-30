extends Node

const MOD_ID := "Dozamigos-DozamigosSharedLootBoxes"
const OPTIONS_ID := "DozamigosSharedLootBoxes"
const LOG_NAME := "Dozamigos-DozamigosSharedLootBoxes"

var mod_dir_path := ""
var share_loot_boxes := true
var _mod_options = null

func _init() -> void:
	mod_dir_path = ModLoaderMod.get_unpacked_dir().plus_file(MOD_ID)
	_add_translations()
	var extensions := mod_dir_path.plus_file("extensions")
	ModLoaderMod.install_script_extension(extensions.plus_file("main.gd"))
	ModLoaderMod.install_script_extension(extensions.plus_file("mod_info_container.gd"))

func _ready() -> void:
	ModLoaderLog.info("Ready", LOG_NAME)
	call_deferred("_register_mod_options")

func _register_mod_options() -> void:
	var parent = get_parent()
	if parent == null:
		return
	var mod_options_root = parent.get_node_or_null("Oudstand-ModOptions")
	if mod_options_root == null:
		ModLoaderLog.warning("ModOptions is not installed. Loot boxes stay shared.", LOG_NAME)
		return
	_mod_options = mod_options_root.get_node_or_null("ModOptions")
	if _mod_options == null or not _mod_options.has_method("register_mod_options"):
		return

	_mod_options.register_mod_options(OPTIONS_ID, {
		"sidebar_title": "SHARE_SIDEBAR",
		"tab_title": "SHARE_TAB_TITLE",
		"options": [
			{
				"type": "toggle",
				"id": "SHARE_LOOT_BOXES",
				"label": "SHARE_LOOT_BOXES",
				"default": true
			}
		],
		"info_text": "SHARE_LOOT_BOXES_INFO"
	})
	share_loot_boxes = bool(_mod_options.get_value(OPTIONS_ID, "SHARE_LOOT_BOXES"))
	if not _mod_options.is_connected("config_changed", self, "_on_config_changed"):
		_mod_options.connect("config_changed", self, "_on_config_changed")

func _on_config_changed(mod_id: String, option_id: String, new_value) -> void:
	if mod_id != OPTIONS_ID or option_id != "SHARE_LOOT_BOXES":
		return
	share_loot_boxes = bool(new_value)

func _add_translations() -> void:
	var path := mod_dir_path.plus_file("translations").plus_file("SharedLootBoxes.csv")
	var file := File.new()
	if file.open(path, File.READ) != OK:
		ModLoaderLog.error("Missing translation csv: %s" % path, LOG_NAME)
		return
	var lines = file.get_as_text().split("\n", false)
	file.close()
	if lines.empty():
		return

	var header = lines[0].strip_edges().split(",")
	var translations = []
	for i in range(1, header.size()):
		var locale = header[i].strip_edges()
		if locale == "":
			translations.append(null)
			continue
		var translation := Translation.new()
		translation.locale = locale
		translations.append(translation)

	for line_i in range(1, lines.size()):
		var row = lines[line_i].strip_edges().split(",")
		if row.size() < 2 or row[0] == "":
			continue
		for i in range(1, row.size()):
			if i - 1 >= translations.size() or translations[i - 1] == null:
				continue
			translations[i - 1].add_message(row[0], row[i])

	for translation in translations:
		if translation != null:
			TranslationServer.add_translation(translation)
