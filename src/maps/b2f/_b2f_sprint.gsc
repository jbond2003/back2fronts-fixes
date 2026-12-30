#include maps\_utility;

// ===================================================
// Custom script that enables sprinting feature ingame
// Author: Tomalla
// Date: 06-2011
// ===================================================

main()
{
	// Weapons used for sprinting:
	// * First argument: normal sprinting
	// * Second argument: reduced sprinting (used for heavier weapons), when not specified, the first weapon is used in both cases
	init("sprintA", "sprintB");

	// The sprinting will be disabled entirely when using one of the following weapons:
	addDisable("30calport");
	addDisable("ptrs41");

	// The sprinting will be reduced when using one of the following weapons:

	addReduce("bar");
	addReduce("bar_semi");
	addReduce("barearly");
	addReduce("barearly_semi");
	addReduce("bazooka");
	addReduce("breda");
	addReduce("bren");
	addReduce("bren_semi");
	addReduce("dp28port");
	addReduce("m1a1bazooka");
	addReduce("m9bazooka");
	addReduce("mg34port");
	addReduce("mg34port_semi");
	addReduce("mg42port");
	addReduce("ofenrohrschck");
	addReduce("panzerschreck");
	addReduce("zb26");
	addReduce("zb26_semi");

	// How much capacity will the sprint have (showed up as the starting ammo)
	// Remember to adjust the maximum ammo for the weapon file used for sprinting accordingly
	// Default: 100
	setMaxPower(100);

	// How many points (ammo) will be spent while sprinting per second
	// Default: 33.33 pts/s
	setUseRate(20);

	// How many points (ammo) will be regained when not sprinting per second
	// Default: 16.67 pts/s
	setRegainRate(8);

	// The following functions control the detection of a double tap:
	// * IntervalA is a maximum time (in ms) the key should stay pressed in order to be treated as a double tap
	// * IntervalB is a maximum time (in ms) the key should remain released in order to be treated as a double tap
	// The default value for both fields is: 700ms
	// When both conditions are met, the next tap will start a sprint

	setIntervalA(700);
	setIntervalB(700);

	// The arguments represent the X and Y coordinates of a bottom left corner of a whole HUD set (counted from the bottom left corner of a screen)
	// Default: (13, -13)
	setHUDCoords(5, -5);

	run();
}

	// Additional functions, which can be used:

	// sprint_disable();
	// Used to manually disable a sprinting feature, for example in SP campaigns when driving a car, or something

	// sprint_enable();
	// When sprinting is already disabled by the above function, use this one to enable it back again

//=========================================================================================================

sprint_enable()
{
	level notify("sprinting enabled");
	level._b2f_sprint.enabled = true;
}

sprint_disable()
{
	level notify("sprinting disabled");
	level._b2f_sprint.enabled = false;
}

run()
{
	bobRestore();
	level.player thread useMsg();
	level.player thread monitor();
	level.player thread stockManager();
	level.player thread afterLife();
}

monitor()
{
	self endon("death");

	for(;;)
	{
		// zzz_b2f_weapon_fix: sprint by holding shift instead of double tapping use
		self waittill("use button pressed");

		if(!canSprint())
			continue;

		// The sprint is being triggered
		self notify("started sprinting");

		level._b2f_sprint.sprinting = true;
		item = level._b2f_sprint.item;
		if(isReduced(self getCurrentWeapon()))
			item = level._b2f_sprint.item_slow;

		weaponA = self getWeaponSlotWeapon("primary");
		ammoA = self getWeaponSlotAmmo("primary");
		clipA = self getWeaponSlotClipAmmo("primary");

		weaponB = self getWeaponSlotWeapon("primaryb");
		ammoB = self getWeaponSlotAmmo("primaryb");
		clipB = self getWeaponSlotClipAmmo("primaryb");

		currentWeapon = self getCurrentWeapon();
		slotActive = "primary";

		if(weaponA != weaponB)
			if(currentWeapon == weaponB)
				slotActive = "primaryb";

		self setWeaponSlotWeapon("primary", item);
		self setWeaponSlotWeapon("primaryb", "none");
		self switchToWeapon(item);

		bobReduce();
		monitor_sprintEnd();
		bobRestore();
		self notify("finished sprinting");

		// Restoring the settings
		level._b2f_sprint.sprinting = false;

		self setWeaponSlotWeapon("primary", weaponA);
		self setWeaponSlotAmmo("primary", ammoA);
		self setWeaponSlotClipAmmo("primary", clipA);

		self setWeaponSlotWeapon("primaryb", weaponB);
		self setWeaponSlotAmmo("primaryb", ammoB);
		self setWeaponSlotClipAmmo("primaryb", clipB);

		if(slotActive == "primary")
			self switchToWeapon(weaponA);
		else
		{
			assert(slotActive == "primaryb");
			self switchToWeapon(weaponB);
		}
	}
}

// zzz_b2f_weapon_fix: waits while shift is held until the player can sprint. Aiming cancels it, so shift
// stays hold breath for as long as you aim, and letting go of aim doesn't start a sprint by itself.
canSprint()
{
	while(sprintKeyPressed())
	{
		if(self playerads() > 0)
			return false;

		weapon = self getCurrentWeapon();
		if(level._b2f_sprint.enabled && level._b2f_sprint.power > 5 && weapon != "none" && !isDisabled(weapon) && self getstance() == "stand" && inputTest())
			return true;

		wait(0.05);
	}
	return false;
}

sprintKeyPressed()
{
	return self buttonPressed("SHIFT");
}

monitor_sprintEnd()
{
	ent = spawnstruct();
	thread mseA(ent);
	thread mseB(ent);
	thread mseC(ent);
	thread mseD(ent);

	ent waittill("done", msg);
//	msg(msg);
}

mseD(ent)
{
	ent endon("done");
	level waittill("sprinting disabled");
	ent notify("done", "[D] Sprinting's been disabled!");
}

mseC(ent)
{
	ent endon("done");

	vec_tolerance = 2;
	lorig = self getorigin();

	for(;;)
	{
		while(inputTest() && self getStance() == "stand" && !vec_equal(lorig, self getorigin(), vec_tolerance))
		{
//			msg(lorig);
			lorig = self getorigin();
			wait(0.08);
		}

		wait(0.19);								// Tolerance level

		if(!inputTest() || self getStance() != "stand" || vec_equal(lorig, self getorigin(), vec_tolerance))
			break;
	}

	ent notify("done", "[C] Player's stood in place / has not stand stance");
}

mseB(ent)
{
	ent endon("done");
	self waittill("sprinting depleted");
	ent notify("done", "[B] Player's too exhausted");
}

mseA(ent)
{
	ent endon("done");
	self waittill("use button released");
	ent notify("done", "[A] Use button released");
}

useMsg()
{
	tickTime = 0.01;

	if(self sprintKeyPressed())
	{
		while(self sprintKeyPressed())
			wait(tickTime);

		self notify("use button released");
	}

	for(;;)
	{
		while(!(self sprintKeyPressed()))
			wait(tickTime);

		self notify("use button pressed");

		while(self sprintKeyPressed())
			wait(tickTime);

		self notify("use button released");
	}
}

stockManager()
{
	tickTime = 0.1;

	ent = spawnstruct();
	ent.playing = false;

	thread visuals_update();

	for(;;)
	{
		wait(tickTime);

		if(level._b2f_sprint.sprinting)
		{
			thread sprintSound(ent, "sprint_plr_run");
			level._b2f_sprint.power -= (tickTime * level._b2f_sprint.userate);
			if(level._b2f_sprint.power <= 0)
			{
				level._b2f_sprint.power = 0;
				self notify("sprinting depleted");
			}
			ammo_update();
		} else
		{
			if(level._b2f_sprint.power == level._b2f_sprint.maxpower)
				continue;

			thread sprintSound(ent, "sprint_plr_recover");
			level._b2f_sprint.power += (tickTime * level._b2f_sprint.regainrate);
			if(level._b2f_sprint.power >= level._b2f_sprint.maxpower)
				level._b2f_sprint.power = level._b2f_sprint.maxpower;
		}
	}
}

visuals_update()
{
	self endon("death");
	for(;;)
	{
		self waittill("started sprinting");
		level._b2f_sprint.HUDPG setShader("gfx/hud/hud@sprint_bar.tga", int(level._b2f_sprint.HUDWidth*level._b2f_sprint.power/level._b2f_sprint.maxpower), level._b2f_sprint.HUDHeight);
		level._b2f_sprint.HUDPG scaleOverTime(level._b2f_sprint.power/level._b2f_sprint.userate, 1, level._b2f_sprint.HUDHeight);

		self waittill("finished sprinting");
		if(level._b2f_sprint.power == 0)
			level._b2f_sprint.HUDPG setShader("gfx/hud/hud@sprint_bar.tga", 1, level._b2f_sprint.HUDHeight);
		else
			level._b2f_sprint.HUDPG setShader("gfx/hud/hud@sprint_bar.tga", int(level._b2f_sprint.HUDWidth*level._b2f_sprint.power/level._b2f_sprint.maxpower), level._b2f_sprint.HUDHeight);
		level._b2f_sprint.HUDPG scaleOverTime((level._b2f_sprint.maxpower-level._b2f_sprint.power)/level._b2f_sprint.regainrate, level._b2f_sprint.HUDWidth, level._b2f_sprint.HUDHeight);
	}
}

sprintSound(ent, str)
{
	if(ent.playing)
		return;

	ent.playing = true;

	// Compute the sound delay interval
	delay = 0;
	d_max = 2.5;
	d_min = 0.03;

	slope = 0.08;									// 1.5 is already a straight line, the less the better effect

	perc = 1.0 - level._b2f_sprint.power/level._b2f_sprint.maxpower;
	delay = ((d_max-d_min)*slope*slope+(d_max-d_min)*slope)/(perc+slope)+(d_min-d_max)*slope+d_min;

//	msg("waiting: "+delay);
	wait(delay);

	self playSound(str, "SS");
	self waittill("SS");

	ent.playing = false;
}

ammo_update()
{
	assert(self getWeaponSlotWeapon("primary") == level._b2f_sprint.item || self getWeaponSlotWeapon("primary") == level._b2f_sprint.item_slow);

	if(self getWeaponSlotAmmo("primary") != level._b2f_sprint.power)
		self setWeaponSlotAmmo("primary", int(level._b2f_sprint.power));
}

afterLife()
{
	self waittill("death");
	arr = [];
	arr[0] = getentarray("weapon_"+level._b2f_sprint.item, "classname");
	arr[1] = getentarray("weapon_"+level._b2f_sprint.item_slow, "classname");

	ent = spawnstruct();

	for(i=0; i<=1; i++)
		for(k=0; k<arr[i].size; k++)
			ent thread queue_delete(arr[i][k]);

	ent notify("kaboom");
}

queue_delete(obj)
{
	self waittill("kaboom");
	obj delete();
}

isDisabled(weapon)
{
	for(i=0; i<level._b2f_sprint.disable.size; i++)
		if(weapon == level._b2f_sprint.disable[i])
			return true;
	return false;
}

isReduced(weapon)
{
	for(i=0; i<level._b2f_sprint.reduce.size; i++)
		if(weapon == level._b2f_sprint.reduce[i])
			return true;
	return false;
}

init(item, item_slow)
{
	assertEx(isDefined(item), "Specify the sprinting item ( weapon )!");

	precacheItem(item);
	if(isDefined(item_slow))
		precacheItem(item_slow);

	level._b2f_sprint = spawnstruct();
	level._b2f_sprint.enabled = true;
	level._b2f_sprint.sprinting = false;

	level._b2f_sprint.intervalA = 700;
	level._b2f_sprint.intervalB = 700;

	level._b2f_sprint.maxpower = 100;
	level._b2f_sprint.power = 100;
	level._b2f_sprint.userate = 33.33;						// How many points per second
	level._b2f_sprint.regainrate = 16.67;						// How many points per second

	level._b2f_sprint.disable = [];
	level._b2f_sprint.reduce = [];

	level._b2f_sprint.item = item;
	level._b2f_sprint.item_slow = item;
	if(isDefined(item_slow))
		level._b2f_sprint.item_slow = item_slow;

	level._b2f_sprint.HUDHeight = 12;
	level._b2f_sprint.HUDWidth = 128;

	level._b2f_sprint.HUDFront = newHudElem();
	level._b2f_sprint.HUDFront.horzAlign = "left";					// Screen
	level._b2f_sprint.HUDFront.vertAlign = "bottom";
	level._b2f_sprint.HUDFront.alignX = "left";
	level._b2f_sprint.HUDFront.alignY = "bottom";
	level._b2f_sprint.HUDFront.x = 27;
	level._b2f_sprint.HUDFront.y = 0;
	level._b2f_sprint.HUDFront.alpha = 1;
	level._b2f_sprint.HUDFront.sort = 6;
	level._b2f_sprint.HUDFront.color = (196/255,225/255,255/255);
	level._b2f_sprint.HUDFront setShader("gfx/hud/hud@sprint_back.tga", level._b2f_sprint.HUDWidth, level._b2f_sprint.HUDHeight);

	level._b2f_sprint.HUDPG = newHudElem();
	level._b2f_sprint.HUDPG.horzAlign = "left";					// Screen
	level._b2f_sprint.HUDPG.vertAlign = "bottom";
	level._b2f_sprint.HUDPG.alignX = "left";
	level._b2f_sprint.HUDPG.alignY = "bottom";
	level._b2f_sprint.HUDPG.x = 27;
	level._b2f_sprint.HUDPG.y = 0;
	level._b2f_sprint.HUDPG.alpha = 1;
	level._b2f_sprint.HUDPG.sort = 5;
	level._b2f_sprint.HUDPG.color = (90/255,90/255,160/255);			// Original (242/255,249/255,1)
	level._b2f_sprint.HUDPG setShader("gfx/hud/hud@sprint_bar.tga", level._b2f_sprint.HUDWidth, level._b2f_sprint.HUDHeight);

	level._b2f_sprint.HUDSprite = newHudElem();
	level._b2f_sprint.HUDSprite.horzAlign = "left";					// Screen
	level._b2f_sprint.HUDSprite.vertAlign = "bottom";
	level._b2f_sprint.HUDSprite.alignX = "left";
	level._b2f_sprint.HUDSprite.alignY = "bottom";
	level._b2f_sprint.HUDSprite.x = 0;
	level._b2f_sprint.HUDSprite.y = 1;
	level._b2f_sprint.HUDSprite.alpha = 1;
	level._b2f_sprint.HUDSprite.sort = 5;
	level._b2f_sprint.HUDSprite.color = (1,1,1);
	level._b2f_sprint.HUDSprite setShader("stance_sprint", 32, 32);
}

addReduce(str)
{
	assertEx(isDefined(level._b2f_sprint), "Call init() function first!");
	level._b2f_sprint.reduce[level._b2f_sprint.reduce.size] = str;
}

addDisable(str)
{
	assertEx(isDefined(level._b2f_sprint), "Call init() function first!");
	level._b2f_sprint.disable[level._b2f_sprint.disable.size] = str;
}

SetRegainRate(val)
{
	assertEx(isDefined(level._b2f_sprint), "Call init() function first!");
	level._b2f_sprint.regainrate = val;
}

setUseRate(val)
{
	assertEx(isDefined(level._b2f_sprint), "Call init() function first!");
	level._b2f_sprint.userate = val;
}

setMaxPower(val)
{
	assertEx(isDefined(level._b2f_sprint), "Call init() function first!");
	level._b2f_sprint.maxpower = val;
}

setIntervalA(val)
{
	assertEx(isDefined(level._b2f_sprint), "Call init() function first!");
	level._b2f_sprint.intervalA = val;
}

setIntervalB(val)
{
	assertEx(isDefined(level._b2f_sprint), "Call init() function first!");
	level._b2f_sprint.intervalB = val;
}

setHUDCoords(x,y)
{
	assertEx(isDefined(level._b2f_sprint), "Call init() function first!");

	level._b2f_sprint.HUDSprite.x = x;
	level._b2f_sprint.HUDSprite.y = y;

	level._b2f_sprint.HUDFront.x = x+27;
	level._b2f_sprint.HUDFront.y = y-7;

	level._b2f_sprint.HUDPG.x = x+27;
	level._b2f_sprint.HUDPG.y = y-7;
}

inputTest()
{
	in = self getNormalizedMovement();
	if(in[0] == 0 && in[1] == 0)
		return false;
	return true;
}

vec_equal(vec1, vec2, t)
{
	for(i=0; i<3; i++)
		if(abs(vec1[i]-vec2[i]) >= t)
			return false;
	return true;
}

msg(str)
{
	iprintlnbold(str);
}

// zzz_b2f_weapon_fix: 1.1 fix 29, less camera movement while sprinting. The normal value is kept in a cvar so it
// survives a level change in mid sprint. If the game has no such setting nothing is changed.
bobReduce()
{
	if(getcvar("bg_bobAmplitudeStanding") == "")
		return;
	if(getcvar("zzz_bob_normal") == "")
		setcvar("zzz_bob_normal", getcvar("bg_bobAmplitudeStanding"));
	setcvar("bg_bobAmplitudeStanding", getcvarfloat("zzz_bob_normal") * 0.5);
}

bobRestore()
{
	if(getcvar("zzz_bob_normal") != "")
		setcvar("bg_bobAmplitudeStanding", getcvar("zzz_bob_normal"));
}
