extends "res://main.gd"

const MOD_NODE := "/root/ModLoader/Dozamigos-DozamigosSharedLootBoxes"

# Vanilla 1.2 assigns one crate (least-served if share-coop-loot is on).
# This copies that crate to every other player after the original pickup runs,
# so DLC effects, healing and challenges on the picker stay intact.
func on_consumable_picked_up(consumable: Node, player_index: int) -> void:
	var data = consumable.consumable_data if consumable != null else null
	var share = _should_share(data)
	var before = _queue_sizes() if share else []
	.on_consumable_picked_up(consumable, player_index)
	if share:
		_share_with_others(data, before)

func _should_share(data) -> bool:
	if data == null or not data.to_be_processed_at_end_of_wave:
		return false
	if not _sharing_enabled():
		return false
	var id_hash = data.my_id_hash
	return id_hash == Keys.consumable_item_box_hash or id_hash == Keys.consumable_legendary_item_box_hash

func _sharing_enabled() -> bool:
	var mod = get_node_or_null(MOD_NODE)
	if mod == null:
		return true
	return mod.share_loot_boxes

func _queue_sizes() -> Array:
	var sizes := []
	var player_count = RunData.get_player_count()
	for i in player_count:
		sizes.append(_consumables_to_process[i].size())
	return sizes

func _share_with_others(consumable_data, before: Array) -> void:
	var player_count = RunData.get_player_count()
	var someone_received := false
	for i in player_count:
		if i < before.size() and _consumables_to_process[i].size() != before[i]:
			someone_received = true
			break
	if not someone_received:
		return

	for i in player_count:
		if i < before.size() and _consumables_to_process[i].size() != before[i]:
			continue
		var consumable_to_process = UpgradesUI.ConsumableToProcess.new()
		consumable_to_process.consumable_data = consumable_data
		consumable_to_process.player_index = i
		_consumables_to_process[i].push_back(consumable_to_process)
		_things_to_process_player_containers[i].consumables.add_element(consumable_data)
		RunData.get_player_effects(i)[Keys.crates_collected_hash] += 1
		LinkedStats.reset_player(i)
		ChallengeService.try_complete_challenge(ChallengeService.chal_crate_expectations_hash, RunData.get_player_effect(Keys.crates_collected_hash, i))
