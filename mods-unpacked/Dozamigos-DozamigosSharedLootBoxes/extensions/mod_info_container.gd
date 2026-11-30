extends "res://ui/menus/pages/mods/mod_info_container.gd"

const OUR_MOD_ID := "Dozamigos-DozamigosSharedLootBoxes"

func set_data(mod) -> void:
	.set_data(mod)
	if mod == null or mod.manifest == null:
		return
	if mod.manifest.get_mod_id() != OUR_MOD_ID:
		return
	_mod_description.bbcode_text = tr("SHARE_LOOT_BOXES_INFO")
