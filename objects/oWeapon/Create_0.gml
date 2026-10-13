sprite_index = wid.projectile_sprite;
c = method(self, wid.run_create);
bs = method(self, wid.run_begin_step);
s = method(self, wid.run_step);
es = method(self, wid.run_end_step);
d = method(self, wid.run_draw);
on_hit = method(self, wid.run_on_hit);
clean_up = method(self, wid.clean_up);
on_animation_end = method(self, wid.run_on_animation_end);
level = wid.level;
max_projectiles = wid.shoots[level];
afterimage = wid.afterimage;
afterimage_array = [];
after_next_frame = AirLib.frame;
if (image_xscale == 1) {
	image_xscale = image_xscale * wid.area[level];
	image_yscale = image_yscale * wid.area[level];
}
if (player_have_item("Corporate_Pin")) {
	var multiplier = round((GameData.Pickup - 100) / 40);
	var base_multiplier = get_item_data("Corporate_Pin").multiplier;
	var end_multiplier = base_multiplier * multiplier;
	//trace($"base: {base_multiplier}, mult: {multiplier}, end: {end_multiplier}");
	image_xscale = image_xscale + end_multiplier;
	image_yscale = image_yscale + end_multiplier;
}
switch (wid.enchantment) {
	case weapon_enchantments.Projectile:
		max_projectiles++;
		break;
	case weapon_enchantments.Size:
		image_xscale *= 1.15;
		image_yscale *= 1.15;
		break;
}
c();
hit_frame = 0;
hits = wid.hits[level];
last_frame = AirLib.frame + wid.duration[level];
if (wid.sound != undefined) {
	audio_play_sound(wid.sound, 0, 0, GameConfig.sound_volume);
}
dmg = 0;
crit_chance_bonus = 1;
crit_dmg_bonus = 1;
