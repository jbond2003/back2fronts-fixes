// _loadout.gsc
// ============
//
// Mission loadout (player)
//
// Back2Fronts mod log
// -------------------
// Default loadouts tweaked
// Weapon carry over enabled
// Ammo refilling enabled
// Selectable loadouts created
// Faction-based binocular system created

init_loadout()
{
	init_nation_loadout_cvars();	// zzz_b2f_weapon_fix: per-nation loadout picks
	give_loadout();
	level.loadoutComplete = true;
	level notify ("loadout complete");
}

give_loadout()
{

	if(!(isdefined(game["gaveweapons"])))
		game["gaveweapons"] = 0;

	if(!(isdefined(game["expectedlevel"])))
		game["expectedlevel"] = "";

	if ( game["expectedlevel"] != level.script )
		game["gaveweapons"] = 0;

	if(!(isdefined (level.campaign)))
		level.campaign = "american";

		// Russian campagin

	if(level.script == "moscow")
	{
		thread setup_russian();
		level.campaign = "russian";

		level.player setnormalhealth (1);

		level.player takeallweapons();
			// weapons do not carry over
/*
		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}
*/
		level.player giveWeapon("b_russians");
/*
		level.player giveWeapon("mosin_nagant");
		level.player giveWeapon("tt30");
		level.player giveWeapon("rgd-33russianfrag");
		level.player giveWeapon("smoke_grenade_russian");

		level.player switchToWeapon("mosin_nagant");
		level.player setweaponslotammo("primary", 0);
		level.player setweaponslotclipammo("primary", 0);
		level.player setweaponslotammo("primaryb", 0);
		level.player setweaponslotclipammo("primaryb", 0);
		level.player switchToWeapon("mosin_nagant");
		level.player switchToOffhand("rgd-33russianfrag");
*/
		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "demolition")
	{
		thread setup_russian();
		level.campaign = "russian";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("b_russians");
/*
		level.player giveWeapon("mosin_nagant");
		level.player giveWeapon("tt30");
		level.player giveWeapon("rgd-33russianfrag");
		level.player giveWeapon("smoke_grenade_russian");

		level.player switchToWeapon("mosin_nagant");
		level.player switchToOffhand("rgd-33russianfrag");
*/
		thread getaweapon_ru("russian_guns");
		thread getasidearm_ru("russian_secs");
		thread getanade_ru("russian_nades");
		thread getasmoke_ru("russian_smokes");

		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "tankhunt")
	{
		thread setup_russian();
		level.campaign = "russian";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("b_russians");
/*
		level.player giveWeapon("svt40");
		level.player giveWeapon("tt30");
		level.player giveWeapon("rgd-33russianfrag");
		level.player giveWeapon("smoke_grenade_russian");

		level.player switchToWeapon("svt40");
		level.player switchToOffhand("rgd-33russianfrag");
*/
		thread getaweapon_ru("russian_guns");
		thread getasidearm_ru("russian_secs");
		thread getanade_ru("russian_nades");
		thread getasmoke_ru("russian_smokes");

		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "trainyard")
	{
		thread setup_russian();
		level.campaign = "russian";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("b_russians");
/*
		level.player giveWeapon("svt40");
		level.player giveWeapon("tt30");
//		level.player giveWeapon("rgd-33russianfrag");
//		level.player giveWeapon("smoke_grenade_russian");

		level.player switchToWeapon("svt40");
		level.player switchToOffhand("rgd-33russianfrag");
*/
		thread getaweapon_ru("russian_guns");
		thread getasidearm_ru("russian_secs");
		thread getanade_ru("russian_nades");
		thread getasmoke_ru("russian_smokes");

		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "downtown_assault")
	{
		thread setup_russian();
		level.campaign = "russian";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("b_russians");
/*
		level.player giveWeapon("mosin_nagant_sniper");
		level.player giveWeapon("tt30");
		level.player giveWeapon("rgd-33russianfrag");
		level.player giveWeapon("smoke_grenade_russian");

		level.player switchToWeapon("mosin_nagant_sniper");
		level.player switchToOffhand("rgd-33russianfrag");
*/
		thread getaweapon_ru("russian_guns");
		thread getasidearm_ru("russian_secs");
		thread getanade_ru("russian_nades");
		thread getasmoke_ru("russian_smokes");

		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "cityhall")
	{
		thread setup_russian();
		level.campaign = "russian";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("b_russians");
/*
		level.player giveWeapon("mosin_nagant_sniper");
		level.player giveWeapon("tt30");
		level.player giveWeapon("rgd-33russianfrag");
		level.player giveWeapon("smoke_grenade_russian");

		level.player switchToWeapon("mosin_nagant_sniper");
		level.player switchToOffhand("rgd-33russianfrag");
*/
		thread getaweapon_ru("russian_guns");
		thread getasidearm_ru("russian_secs");
		thread getanade_ru("russian_nades");
		thread getasmoke_ru("russian_smokes");

		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "downtown_sniper")
	{
		thread setup_russian();
		level.campaign = "russian";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("b_russians");
/*
		level.player giveWeapon("mosin_nagant_sniper");
		level.player giveWeapon("tt30");
		level.player giveWeapon("rgd-33russianfrag");
		level.player giveWeapon("smoke_grenade_russian");

		level.player switchToWeapon("mosin_nagant_sniper");
		level.player switchToOffhand("rgd-33russianfrag");
*/
		thread getaweapon_ru("russian_guns");
		thread getasidearm_ru("russian_secs");
		thread getanade_ru("russian_nades");
		thread getasmoke_ru("russian_smokes");

		game["gaveweapons"] = 1;
		return;
	}

		// British campagin

	if(level.script == "decoytrenches")
	{
		thread setup_british_africa();
		level.campaign = "british";

		level.player setnormalhealth (1);

		level.player takeallweapons();
			// Weapons do not carry over
/*
		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}
*/
		level.player giveWeapon("b_britishs");
/*
		level.player giveWeapon("enfield_scope");
		level.player giveWeapon("webley");
		level.player giveWeapon("mk1britishfrag");
		level.player giveWeapon("smoke_grenade_british");

		level.player switchToWeapon("enfield_scope");
		level.player switchToOffhand("mk1britishfrag");
*/
		thread getaweapon_br("brit_guns");
		thread getasidearm_br("brit_secs");
		thread getanade_br("brit_nades");
		thread getasmoke_br("brit_smokes");

		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "decoytown")
	{
		thread setup_british_africa();
		level.campaign = "british";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("b_britishs");
/*
		level.player giveWeapon("enfield_scope");
		level.player giveWeapon("webley");
		level.player giveWeapon("mk1britishfrag");
		level.player giveWeapon("smoke_grenade_british");

		level.player switchToWeapon("enfield_scope");
		level.player switchToOffhand("mk1britishfrag");
*/
		thread getaweapon_br("brit_guns");
		thread getasidearm_br("brit_secs");
		thread getanade_br("brit_nades");
		thread getasmoke_br("brit_smokes");

		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "elalamein")
	{
		thread setup_british_africa();
		level.campaign = "british";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("b_britishs");
/*
		level.player giveWeapon("enfield_scope");
		level.player giveWeapon("webley");
		level.player giveWeapon("mk1britishfrag");
		level.player giveWeapon("smoke_grenade_british");

		level.player switchToWeapon("enfield_scope");
		level.player switchToOffhand("mk1britishfrag");
*/
		thread getaweapon_br("brit_guns");
		thread getasidearm_br("brit_secs");
		thread getanade_br("brit_nades");
		thread getasmoke_br("brit_smokes");

		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "eldaba")
	{
		thread setup_british_africa();
		level.campaign = "british";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("b_britishs");
/*
		level.player giveWeapon("enfield_scope");
		level.player giveWeapon("webley");
		level.player giveWeapon("mk1britishfrag");
		level.player giveWeapon("smoke_grenade_british");

		level.player switchToWeapon("enfield_scope");
		level.player switchToOffhand("mk1britishfrag");
*/
		thread getaweapon_br("brit_guns");
		thread getasidearm_br("brit_secs");
		thread getanade_br("brit_nades");
		thread getasmoke_br("brit_smokes");

		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "libya")
	{
		thread setup_british_africa();
		level.campaign = "british";

		level.player setnormalhealth (1);

		level.player takeallweapons();
			// Weapons do not carry over
/*
		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}
*/
		level.player giveWeapon("b_crusader");

		level.player giveWeapon("thompson_early");
		level.player giveWeapon("webley");
		level.player giveWeapon("mk1britishfrag");
		level.player giveWeapon("smoke_grenade_british");

		level.player switchToWeapon("thompson_early");
		level.player switchToOffhand("mk1britishfrag");

		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "88ridge")
	{
		thread setup_british_africa();
		level.campaign = "british";

		level.player setnormalhealth (1);

		level.player takeallweapons();
			// Weapons do not carry over
/*
		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}
*/
		level.player giveWeapon("b_crusader");

		level.player giveWeapon("thompson_early");
		level.player giveWeapon("webley");
		level.player giveWeapon("mk1britishfrag");
		level.player giveWeapon("smoke_grenade_british");

		level.player switchToWeapon("thompson_early");
		level.player switchToOffhand("mk1britishfrag");

		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "toujane_ride")
	{
		thread setup_british_africa();
		level.campaign = "british";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("b_britishs");
/*
		level.player giveWeapon("thompson_early");
		level.player giveWeapon("webley");
		level.player giveWeapon("mk1britishfrag");
		level.player giveWeapon("smoke_grenade_british");

		level.player switchToWeapon("thompson_early");
		level.player switchToOffhand("mk1britishfrag");
*/
		thread getaweapon_br("brit_guns");
		thread getasidearm_br("brit_secs");
		thread getanade_br("brit_nades");
		thread getasmoke_br("brit_smokes");

		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "toujane")
	{
		thread setup_british_africa();
		level.campaign = "british";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("b_britishs");
/*
		level.player giveWeapon("thompson_early");
		level.player giveWeapon("webley");
		level.player giveWeapon("mk1britishfrag");
		level.player giveWeapon("smoke_grenade_british");

		level.player switchToWeapon("thompson_early");
		level.player switchToOffhand("mk1britishfrag");
*/
		thread getaweapon_br("brit_guns");
		thread getasidearm_br("brit_secs");
		thread getanade_br("brit_nades");
		thread getasmoke_br("brit_smokes");

		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "matmata")
	{
		thread setup_british_africa();
		level.campaign = "british";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("b_britishs");
/*
		level.player giveWeapon("thompson_early");
		level.player giveWeapon("webley");
		level.player giveWeapon("mk1britishfrag");
		level.player giveWeapon("smoke_grenade_british");

		level.player switchToWeapon("thompson_early");
		level.player switchToOffhand("mk1britishfrag");
*/
		thread getaweapon_br("brit_guns");
		thread getasidearm_br("brit_secs");
		thread getanade_br("brit_nades");
		thread getasmoke_br("brit_smokes");

		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "beltot")
	{
		thread setup_british_normandy();
		level.campaign = "british";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("b_britishs");
/*
		level.player giveWeapon("enfield_scope");
		level.player giveWeapon("hp1935");
		level.player giveWeapon("mk1britishfrag");
		level.player giveWeapon("smoke_grenade_british");

		level.player switchToWeapon("enfield_scope");
		level.player switchToOffhand("mk1britishfrag");
*/
		thread getaweapon_br("brit_guns");
		thread getasidearm_br("brit_secs");
		thread getanade_br("brit_nades");
		thread getasmoke_br("brit_smokes");

		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "crossroads")
	{
		thread setup_british_normandy_wet();
		level.campaign = "british";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("b_britishs");
/*
		level.player giveWeapon("enfield_scope");
		level.player giveWeapon("hp1935");
		level.player giveWeapon("mk1britishfrag");
		level.player giveWeapon("smoke_grenade_british");

		level.player switchToWeapon("enfield_scope");
		level.player switchToOffhand("mk1britishfrag");
*/
		thread getaweapon_br("brit_guns");
		thread getasidearm_br("brit_secs");
		thread getanade_br("brit_nades");
		thread getasmoke_br("brit_smokes");

		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "newvillers")
	{
		thread setup_british_normandy_wet();
		level.campaign = "british";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("b_britishs");
/*
		level.player giveWeapon("enfield_scope");
		level.player giveWeapon("hp1935");
		level.player giveWeapon("mk1britishfrag");
		level.player giveWeapon("smoke_grenade_british");

		level.player switchToWeapon("enfield_scope");
		level.player switchToOffhand("mk1britishfrag");
*/
		thread getaweapon_br("brit_guns");
		thread getasidearm_br("brit_secs");
		thread getanade_br("brit_nades");
		thread getasmoke_br("brit_smokes");

		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "breakout")
	{
		thread setup_british_normandy();
		level.campaign = "british";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("b_britishs");
/*
		level.player giveWeapon("enfield_scope");
		level.player giveWeapon("hp1935");
		level.player giveWeapon("mk1britishfrag");
		level.player giveWeapon("smoke_grenade_british");

		level.player switchToWeapon("enfield_scope");
		level.player switchToOffhand("mk1britishfrag");
*/
		thread getaweapon_br("brit_guns");
		thread getasidearm_br("brit_secs");
		thread getanade_br("brit_nades");
		thread getasmoke_br("brit_smokes");

		game["gaveweapons"] = 1;
		return;
	}

		// American campagin

	if(level.script == "duhoc_assault")
	{
		thread setup_american();
		level.campaign = "american";

		level.player setnormalhealth (1);

		level.player takeallweapons();
			// Weapons do not carry over
/*
		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}
*/
		level.player giveWeapon("binoculars");
/*
		level.player giveWeapon("m1garand");
		level.player giveWeapon("colt");
		level.player giveWeapon("fraggrenade");
		level.player giveWeapon("smoke_grenade_american");

		level.player switchToWeapon("m1garand");
		level.player switchToOffhand("fraggrenade");
*/
		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "duhoc_defend")
	{
		thread setup_american();
		level.campaign = "american";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("binoculars");
/*
		level.player giveWeapon("m1garand");
		level.player giveWeapon("colt");
		level.player giveWeapon("fraggrenade");
		level.player giveWeapon("smoke_grenade_american");

		level.player switchToWeapon("m1garand");
		level.player switchToOffhand("fraggrenade");
*/
		thread getaweapon_us("american_guns");
		thread getasidearm_us("american_secs");
		thread getanade_us("american_nades");
		thread getasmoke_us("american_smokes");

		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "silotown_assault")
	{
		thread setup_american();
		level.campaign = "american";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("binoculars");
/*
		level.player giveWeapon("springfield");
		level.player giveWeapon("colt");
		level.player giveWeapon("fraggrenade");
		level.player giveWeapon("smoke_grenade_american");

		level.player switchToWeapon("springfield");
		level.player switchToOffhand("fraggrenade");
*/
		thread getaweapon_us("american_guns");
		thread getasidearm_us("american_secs");
		thread getanade_us("american_nades");
		thread getasmoke_us("american_smokes");

		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "silotown_defense")
	{
		thread setup_american();
		level.campaign = "american";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("binoculars");
/*
		level.player giveWeapon("springfield");
		level.player giveWeapon("colt");
		level.player giveWeapon("fraggrenade");
		level.player giveWeapon("smoke_grenade_american");

		level.player switchToWeapon("springfield");
		level.player switchToOffhand("fraggrenade");
*/
		thread getaweapon_us("american_guns");
		thread getasidearm_us("american_secs");
		thread getanade_us("american_nades");
		thread getasmoke_us("american_smokes");

		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "bergstein")
	{
		thread setup_american();
		level.campaign = "american";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("binoculars");
/*
		level.player giveWeapon("m1garand");
		level.player giveWeapon("colt");
		level.player giveWeapon("fraggrenade");
		level.player giveWeapon("smoke_grenade_american");

		level.player switchToWeapon("m1garand");
		level.player switchToOffhand("fraggrenade");
*/
		thread getaweapon_us("american_guns");
		thread getasidearm_us("american_secs");
		thread getanade_us("american_nades");
		thread getasmoke_us("american_smokes");

		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "hill400_assault")
	{
		thread setup_american();
		level.campaign = "american";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("binoculars");
/*
		level.player giveWeapon("springfield");
		level.player giveWeapon("colt");
		level.player giveWeapon("fraggrenade");
		level.player giveWeapon("smoke_grenade_american");

		level.player switchToWeapon("springfield");
		level.player switchToOffhand("fraggrenade");
*/
		thread getaweapon_us("american_guns");
		thread getasidearm_us("american_secs");
		thread getanade_us("american_nades");
		thread getasmoke_us("american_smokes");

		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "hill400_defend")
	{
		thread setup_american();
		level.campaign = "american";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("binoculars");
/*
		level.player giveWeapon("springfield");
		level.player giveWeapon("colt");
		level.player giveWeapon("fraggrenade");
		level.player giveWeapon("smoke_grenade_american");

		level.player switchToWeapon("springfield");
		level.player switchToOffhand("fraggrenade");
*/
		thread getaweapon_us("american_guns");
		thread getasidearm_us("american_secs");
		thread getanade_us("american_nades");
		thread getasmoke_us("american_smokes");

		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "rhine")
	{
		thread setup_american();
		level.campaign = "american";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("binoculars");
/*
		level.player giveWeapon("m1garandsc");
		level.player giveWeapon("colt");
		level.player giveWeapon("fraggrenade");
		level.player giveWeapon("smoke_grenade_american");

		level.player switchToWeapon("m1garandsc");
		level.player switchToOffhand("fraggrenade");
*/
		thread getaweapon_us("american_guns");
		thread getasidearm_us("american_secs");
		thread getanade_us("american_nades");
		thread getasmoke_us("american_smokes");

		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "redsquare")
	{
		thread setup_german_winter();
		level.campaign = "russian";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("b_germanys");
/*
		level.player giveWeapon("mg34port");
		level.player giveWeapon("luger");
		level.player giveWeapon("stielhandgranate");
		level.player giveWeapon("nebelkerzgranate");

		level.player switchToWeapon("mg34port");
		level.player switchToOffhand("stielhandgranate");
*/
		thread getaweapon_de("german_guns");
		thread getasidearm_de("german_secs");
		thread getanade_de("german_nades");
		thread getasmoke_de("german_smokes");

		game["gaveweapons"] = 1;
		return;
	}
	
	if(level.script == "pyrrhic")
	{
		thread setup_german_normandy();
		level.campaign = "russian";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("b_germanys");
/*
		level.player giveWeapon("mg34port");
		level.player giveWeapon("luger");
		level.player giveWeapon("stielhandgranate");
		level.player giveWeapon("nebelkerzgranate");

		level.player switchToWeapon("mg34port");
		level.player switchToOffhand("stielhandgranate");
*/
		thread getaweapon_de("german_guns");
		thread getasidearm_de("german_secs");
		thread getanade_de("german_nades");
		thread getasmoke_de("german_smokes");

		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "leningrad")
	{
		thread setup_russian();
		level.campaign = "russian";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("b_russians");
/*
		level.player giveWeapon("svt40");
		level.player giveWeapon("tt30");
		level.player giveWeapon("rgd-33russianfrag");
		level.player giveWeapon("smoke_grenade_russian");

		level.player switchToWeapon("svt40");
		level.player switchToOffhand("rgd-33russianfrag");
*/
		thread getaweapon_ru("russian_guns");
		thread getasidearm_ru("russian_secs");
		thread getanade_ru("russian_nades");
		thread getasmoke_ru("russian_smokes");

		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "leoncod2-map1a")
	{
		thread setup_hands();
		level.campaign = "russian";

		level.player setnormalhealth (1);

		level.player takeallweapons();
			// Weapons do not carry over
/*
		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("b_russians");

		level.player giveWeapon("mosin_nagant_sniper");
		level.player giveWeapon("tt30");
		level.player giveWeapon("rgd-33russianfrag");
		level.player giveWeapon("smoke_grenade_russian");

		level.player switchToWeapon("mosin_nagant_sniper");
		level.player switchToOffhand("rgd-33russianfrag");
*/
		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "stalingrad")
	{
		thread setup_russian();
		level.campaign = "russian";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("b_russians");

		// zzz_b2f_weapon_fix: 1.1 fix 2, scoped Mosin and Nagant revolver, grenades from the loadout menu
		precacheItem("nagant");
		level.player giveWeapon("mosin_nagant_sniper");
		level.player giveWeapon("nagant");
		level.player switchToWeapon("mosin_nagant_sniper");
		thread getanade_ru("russian_nades");
		thread getasmoke_ru("russian_smokes");
/*
		thread getaweapon_ru("russian_guns");
		thread getasidearm_ru("russian_secs");
		thread getanade_ru("russian_nades");
		thread getasmoke_ru("russian_smokes");
*/
		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "eyr2")
	{
		thread setup_british_normandy();
		level.campaign = "british";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("b_britishs");
/*
		level.player giveWeapon("enfield_scope");
		level.player giveWeapon("hp1935");
		level.player giveWeapon("mk1britishfrag");
		level.player giveWeapon("smoke_grenade_british");

		level.player switchToWeapon("enfield_scope");
		level.player switchToOffhand("mk1britishfrag");
*/
		thread getaweapon_br("brit_guns");
		thread getasidearm_br("brit_secs");
		thread getanade_br("brit_nades");
		thread getasmoke_br("brit_smokes");

		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "radio_base")
	{
		thread setup_british_normandy_wet();
		level.campaign = "american";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("b_britishs");
/*
		level.player giveWeapon("enfield_scope");
		level.player giveWeapon("hp1935");
		level.player giveWeapon("mk1britishfrag");
		level.player giveWeapon("smoke_grenade_british");

		level.player switchToWeapon("enfield_scope");
		level.player switchToOffhand("mk1britishfrag");
*/
		thread getaweapon_br("brit_guns");
		thread getasidearm_br("brit_secs");
		thread getanade_br("brit_nades");
		thread getasmoke_br("brit_smokes");

		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "angoville")
	{
		thread setup_american();
		level.campaign = "american";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("binoculars");
/*
		level.player giveWeapon("m1garand");
		level.player giveWeapon("colt");
		level.player giveWeapon("fraggrenade");
		level.player giveWeapon("smoke_grenade_american");

		level.player switchToWeapon("m1garand");
		level.player switchToOffhand("fraggrenade");
*/
		thread getaweapon_us("american_guns");
		thread getasidearm_us("american_secs");
		thread getanade_us("american_nades");
		thread getasmoke_us("american_smokes");

		game["gaveweapons"] = 1;
		return;
	}

	if(level.script == "lamaire")
	{
		thread setup_american();
		level.campaign = "american";

		level.player setnormalhealth (1);

		if(game["gaveweapons"] == 1)
		{
			thread refill_ammo();
			// Weapons carry over but are refilled
			return;
		}

		level.player giveWeapon("binoculars");
/*
		level.player giveWeapon("m1garand");
		level.player giveWeapon("colt");
		level.player giveWeapon("fraggrenade");
		level.player giveWeapon("smoke_grenade_american");

		level.player switchToWeapon("m1garand");
		level.player switchToOffhand("fraggrenade");
*/
		thread getaweapon_us("american_guns");
		thread getasidearm_us("american_secs");
		thread getanade_us("american_nades");
		thread getasmoke_us("american_smokes");

		game["gaveweapons"] = 1;
		return;
	}

//	The level.script is not a single player level. give default weapons
	println ("Z:     No level listing in _loadout.gsc, giving default guns");

	if (level.campaign == "british")
		thread setup_british_normandy();
	else if (level.campaign == "russian")
		thread setup_russian();
	else
	{
		thread setup_american();
		level.campaign = "american";
	}
/*
//	level.player giveWeapon("binoculars");

	level.player giveWeapon("enfield");
	level.player giveWeapon("webley");
	level.player giveWeapon("mk1britishfrag");
	level.player giveWeapon("smoke_grenade_british");
	level.player switchToWeapon("enfield");
	level.player switchToOffhand("mk1britishfrag");
*/
}

refill_ammo()
{
	weapons = [];

	if(getcvarint("b2f_resupply") !=0)
	{
//	weapons = [];

	// Bullet weapons
	weapons[weapons.size] = "30calport";
	weapons[weapons.size] = "avt40";
	weapons[weapons.size] = "avt40_semi";
	weapons[weapons.size] = "bar";
	weapons[weapons.size] = "bar_semi";
	weapons[weapons.size] = "barearly";
	weapons[weapons.size] = "barearly_semi";
	weapons[weapons.size] = "beretta";
	weapons[weapons.size] = "bergman";
	weapons[weapons.size] = "breda";
	weapons[weapons.size] = "bren";
	weapons[weapons.size] = "bren_semi";
	weapons[weapons.size] = "c96";
	weapons[weapons.size] = "carcano";
//	weapons[weapons.size] = "carcano_semi";
	weapons[weapons.size] = "colt";
	weapons[weapons.size] = "delisle";
	weapons[weapons.size] = "dp28port";
	weapons[weapons.size] = "enfield";
//	weapons[weapons.size] = "enfield_semi";
	weapons[weapons.size] = "enfield_scope";
	weapons[weapons.size] = "fg42";
	weapons[weapons.size] = "fg42_semi";
	weapons[weapons.size] = "fg42early";
	weapons[weapons.size] = "fg42early_semi";
	weapons[weapons.size] = "fg42earlynsc";
	weapons[weapons.size] = "fg42earlynsc_semi";
	weapons[weapons.size] = "fg42nsc";
	weapons[weapons.size] = "fg42nsc_semi";
	weapons[weapons.size] = "g41";
//	weapons[weapons.size] = "g41_semi";
	weapons[weapons.size] = "g43";
	weapons[weapons.size] = "g43_sniper";
	weapons[weapons.size] = "greasegun";
	weapons[weapons.size] = "hdpistol";
	weapons[weapons.size] = "hdpistolsd";
	weapons[weapons.size] = "hp1935";
	weapons[weapons.size] = "kar98k";
//	weapons[weapons.size] = "kar98k_semi";
	weapons[weapons.size] = "kar98k_scoped";
	weapons[weapons.size] = "kar98k_sniper";
	weapons[weapons.size] = "luger";
	weapons[weapons.size] = "lugersd";
	weapons[weapons.size] = "m1a1carbine";
	weapons[weapons.size] = "m1carbine";
	weapons[weapons.size] = "m1garand";
//	weapons[weapons.size] = "m1garand_semi";
	weapons[weapons.size] = "m1garandsc";
	weapons[weapons.size] = "m2carbine";
	weapons[weapons.size] = "m2carbine_semi";
	weapons[weapons.size] = "mab38";
	weapons[weapons.size] = "mab38_semi";
	weapons[weapons.size] = "mg34port";
	weapons[weapons.size] = "mg34port_semi";
	weapons[weapons.size] = "mg42port";
	weapons[weapons.size] = "mosin_nagant";
//	weapons[weapons.size] = "mosin_nagant_semi";
	weapons[weapons.size] = "mosin_nagant_sniper";
	weapons[weapons.size] = "mp38";
	weapons[weapons.size] = "mp40";
	weapons[weapons.size] = "mp41";
	weapons[weapons.size] = "mp41_semi";
	weapons[weapons.size] = "mp44";
	weapons[weapons.size] = "mp44_semi";
	weapons[weapons.size] = "mp44sc";
	weapons[weapons.size] = "mp44sc_semi";
	weapons[weapons.size] = "nagant";
	weapons[weapons.size] = "nagantsd";
	weapons[weapons.size] = "p38";
	weapons[weapons.size] = "p38sd";
	weapons[weapons.size] = "pps42";
	weapons[weapons.size] = "pps43";
	weapons[weapons.size] = "ppsh";
	weapons[weapons.size] = "ppsh_semi";
	weapons[weapons.size] = "ppshlate";
	weapons[weapons.size] = "ppshlate_semi";
	weapons[weapons.size] = "ptrs41";
	weapons[weapons.size] = "shotgun";
	weapons[weapons.size] = "springfield";
	weapons[weapons.size] = "springfieldlate";
	weapons[weapons.size] = "springfieldlatensc";
//	weapons[weapons.size] = "springfieldlatensc_semi";
	weapons[weapons.size] = "springfieldnsc";
//	weapons[weapons.size] = "springfieldnsc_semi";
	weapons[weapons.size] = "sten";
	weapons[weapons.size] = "sten_semi";
	weapons[weapons.size] = "stenlate";
	weapons[weapons.size] = "stenlate_semi";
	weapons[weapons.size] = "stensd";
	weapons[weapons.size] = "stensd_semi";
	weapons[weapons.size] = "svt40";
//	weapons[weapons.size] = "svt40_semi";
	weapons[weapons.size] = "svt40sc";
	weapons[weapons.size] = "sw1917";
	weapons[weapons.size] = "thompson";
	weapons[weapons.size] = "thompson_semi";
	weapons[weapons.size] = "thompson_early";
	weapons[weapons.size] = "thompson_early_semi";
	weapons[weapons.size] = "thompson_latewar";
	weapons[weapons.size] = "thompson_latewar_semi";
	weapons[weapons.size] = "tt30";
	weapons[weapons.size] = "webley";
	weapons[weapons.size] = "zb26";
	weapons[weapons.size] = "zb26_semi";

	// Projectile weapons
	weapons[weapons.size] = "bazooka";
	weapons[weapons.size] = "m1a1bazooka";
	weapons[weapons.size] = "m9bazooka";
	weapons[weapons.size] = "ofenrohrschck";
	weapons[weapons.size] = "panzerfaust";
	weapons[weapons.size] = "panzerschreck";

	// Grenade weapons
//	weapons[weapons.size] = "diakanov_launcher";
	weapons[weapons.size] = "eihandgranate_39";
	weapons[weapons.size] = "f1_russiangrenade";
	weapons[weapons.size] = "fraggrenade";
	weapons[weapons.size] = "gammon_grenade";
	weapons[weapons.size] = "m14thermite";
	weapons[weapons.size] = "m18_gcol_smoke_grenade";
	weapons[weapons.size] = "m18_rcol_smoke_grenade";
	weapons[weapons.size] = "m18_ycol_smoke_grenade";
//	weapons[weapons.size] = "m7_launcher";
	weapons[weapons.size] = "mk1britishfrag";
	weapons[weapons.size] = "molotovcoctail";
	weapons[weapons.size] = "nebelkerzgranate";
//	weapons[weapons.size] = "no1_discharger";
	weapons[weapons.size] = "no69britishatk";
	weapons[weapons.size] = "potato";
	weapons[weapons.size] = "rgd-33russianatck";
	weapons[weapons.size] = "rgd-33russianfrag";
	weapons[weapons.size] = "satchel";
//	weapons[weapons.size] = "schiessbecher_42";
	weapons[weapons.size] = "smoke_grenade_american";
	weapons[weapons.size] = "smoke_grenade_american_night";
	weapons[weapons.size] = "smoke_grenade_british";
	weapons[weapons.size] = "smoke_grenade_german";
	weapons[weapons.size] = "smoke_grenade_russian";
	weapons[weapons.size] = "stielfraggranate";
	weapons[weapons.size] = "stielhandgranate";
	weapons[weapons.size] = "stielhandladungs";
	weapons[weapons.size] = "stielbagsgranate";

		for (i=0;i<weapons.size;i++)
		{
			if (level.player hasWeapon(weapons[i]))
			{
//				if ( (weapons[i] == "bazooka" || weapons[i] == "m1a1bazooka" || weapons[i] == "m9bazooka" || weapons[i] == "ofenrohrschck" || weapons[i] == "panzerfaust" || weapons[i] == "panzerschreck" || weapons[i] == "ptrs41") && level.script != "weaponroom")
//				{
//					println ("z:           taking away weapon: ", weapons[i]);
//					level.player takeWeapon(weapons[i]);
//				}
//				else
//				{
					println ("z:           giving the player max ammo for: ", weapons[i]);
					level.player giveMaxAmmo(weapons[i]);
//				}
			}
			wait 0.05;
		}
	}
}

setup_british_africa()
{
	level.player setViewmodel( "xmodel/viewmodel_hands_british_bare" );
}

setup_british_normandy()
{
	level.player setViewmodel( "xmodel/viewmodel_hands_british" );
}

setup_british_normandy_wet()
{
	level.player setViewmodel( "xmodel/viewmodel_hands_british_wet" );
}

setup_american()
{
	level.player setViewmodel( "xmodel/viewmodel_hands_cloth" );
}

setup_russian()
{
	level.player setViewmodel( "xmodel/viewmodel_hands_russian" );
}

setup_german_afrika()
{
	level.player setViewmodel( "xmodel/viewmodel_hands_german_afrika" );
}

setup_german_normandy()
{
	level.player setViewmodel( "xmodel/viewmodel_hands_german" );
}

setup_german_winter()
{
	level.player setViewmodel( "xmodel/viewmodel_hands_german_winter" );
}

setup_hands()
{
	level.player setViewmodel( "xmodel/viewmodel_hands" );
}

getaweapon_ru(russian_guns)								// Select a primary weapon
{
	if(getcvar("b2f_prime_ru") == "1")
	{
		level.player giveWeapon("mosin_nagant");
		level.player switchToWeapon("mosin_nagant");
	}
	else if(getcvar("b2f_prime_ru") == "2")
	{
		level.player giveWeapon("svt40");
		level.player switchToWeapon("svt40");
	}
	else if(getcvar("b2f_prime_ru") == "3")
	{
		level.player giveWeapon("svt40");
		level.player switchToWeapon("svt40");
	}
	else if(getcvar("b2f_prime_ru") == "4")
	{
		level.player giveWeapon("mosin_nagant_sniper");
		level.player switchToWeapon("mosin_nagant_sniper");
	}
	else if(getcvar("b2f_prime_ru") == "5")
	{
		level.player giveWeapon("mosin_nagant_sniper");
		level.player switchToWeapon("mosin_nagant_sniper");
	}
	else if(getcvar("b2f_prime_ru") == "6")
	{
		level.player giveWeapon("svt40sc");
		level.player switchToWeapon("svt40sc");
	}
	else if(getcvar("b2f_prime_ru") == "7")
	{
		level.player giveWeapon("ppsh");
		level.player switchToWeapon("ppsh");
	}
	else if(getcvar("b2f_prime_ru") == "8")
	{
		level.player giveWeapon("ppshlate");
		level.player switchToWeapon("ppshlate");
	}
	else if(getcvar("b2f_prime_ru") == "9")
	{
		level.player giveWeapon("pps42");
		level.player switchToWeapon("pps42");
	}
	else if(getcvar("b2f_prime_ru") == "10")
	{
		level.player giveWeapon("pps43");
		level.player switchToWeapon("pps43");
	}
	else if(getcvar("b2f_prime_ru") == "11")
	{
		level.player giveWeapon("avt40");
		level.player switchToWeapon("avt40");
	}
	else if(getcvar("b2f_prime_ru") == "12")
	{
		level.player giveWeapon("avt40");
		level.player switchToWeapon("avt40");
	}
	else if(getcvar("b2f_prime_ru") == "13")
	{
		level.player giveWeapon("dp28port");
		level.player switchToWeapon("dp28port");
	}
	else if(getcvar("b2f_prime_ru") == "14")
	{
		level.player giveWeapon("dp28port");
		level.player switchToWeapon("dp28port");
	}
	else if(getcvar("b2f_prime_ru") == "15")
	{
		maps\_random_weapons::getaweapon_ru(russian_guns);
	}
}

getaweapon_br(brit_guns)								// Select a primary weapon
{
	if(getcvar("b2f_prime_br") == "1")
	{
		level.player giveWeapon("enfield");
		level.player switchToWeapon("enfield");
	}
	else if(getcvar("b2f_prime_br") == "2")
	{
		level.player giveWeapon("enfield");
		level.player switchToWeapon("enfield");
	}
	else if(getcvar("b2f_prime_br") == "3")
	{
		level.player giveWeapon("enfield");
		level.player switchToWeapon("enfield");
	}
	else if(getcvar("b2f_prime_br") == "4")
	{
		level.player giveWeapon("enfield_scope");
		level.player switchToWeapon("enfield_scope");
	}
	else if(getcvar("b2f_prime_br") == "5")
	{
		level.player giveWeapon("enfield_scope");
		level.player switchToWeapon("enfield_scope");
	}
	else if(getcvar("b2f_prime_br") == "6")
	{
		level.player giveWeapon("enfield_scope");
		level.player switchToWeapon("enfield_scope");
	}
	else if(getcvar("b2f_prime_br") == "7")
	{
		level.player giveWeapon("thompson_early");
		level.player switchToWeapon("thompson_early");
	}
	else if(getcvar("b2f_prime_br") == "8")
	{
		level.player giveWeapon("thompson");
		level.player switchToWeapon("thompson");
	}
	else if(getcvar("b2f_prime_br") == "9")
	{
		level.player giveWeapon("sten");
		level.player switchToWeapon("sten");
	}
	else if(getcvar("b2f_prime_br") == "10")
	{
		level.player giveWeapon("stensd");
		level.player switchToWeapon("stensd");
	}
	else if(getcvar("b2f_prime_br") == "11")
	{
		level.player giveWeapon("stenlate");
		level.player switchToWeapon("stenlate");
	}
	else if(getcvar("b2f_prime_br") == "12")
	{
		level.player giveWeapon("delisle");
		level.player switchToWeapon("delisle");
	}
	else if(getcvar("b2f_prime_br") == "13")
	{
		level.player giveWeapon("bren");
		level.player switchToWeapon("bren");
	}
	else if(getcvar("b2f_prime_br") == "14")
	{
		level.player giveWeapon("bren");
		level.player switchToWeapon("bren");
	}
	else if(getcvar("b2f_prime_br") == "15")
	{
		maps\_random_weapons::getaweapon_br(brit_guns);
	}
}

getaweapon_us(american_guns)								// Select a primary weapon
{	
	if(getcvar("b2f_prime_us") == "1")
	{
		level.player giveWeapon("springfieldnsc");
		level.player switchToWeapon("springfieldnsc");
	}
	else if(getcvar("b2f_prime_us") == "2")
	{
		level.player giveWeapon("springfieldlatensc");
		level.player switchToWeapon("springfieldlatensc");
	}
	else if(getcvar("b2f_prime_us") == "3")
	{
		level.player giveWeapon("m1garand");
		level.player switchToWeapon("m1garand");
	}
	else if(getcvar("b2f_prime_us") == "4")
	{
		level.player giveWeapon("springfield");
		level.player switchToWeapon("springfield");
	}
	else if(getcvar("b2f_prime_us") == "5")
	{
		level.player giveWeapon("springfieldlate");
		level.player switchToWeapon("springfieldlate");
	}
	else if(getcvar("b2f_prime_us") == "6")
	{
		level.player giveWeapon("m1garandsc");
		level.player switchToWeapon("m1garandsc");
	}
	else if(getcvar("b2f_prime_us") == "7")
	{
		level.player giveWeapon("thompson");
		level.player switchToWeapon("thompson");
	}
	else if(getcvar("b2f_prime_us") == "8")
	{
		level.player giveWeapon("thompson_latewar");
		level.player switchToWeapon("thompson_latewar");
	}
	else if(getcvar("b2f_prime_us") == "9")
	{
		level.player giveWeapon("greasegun");
		level.player switchToWeapon("greasegun");
	}
	else if(getcvar("b2f_prime_us") == "10")
	{
		level.player giveWeapon("m1carbine");
		level.player switchToWeapon("m1carbine");
	}
	else if(getcvar("b2f_prime_us") == "11")
	{
		level.player giveWeapon("m2carbine");
		level.player switchToWeapon("m2carbine");
	}
	else if(getcvar("b2f_prime_us") == "12")
	{
		level.player giveWeapon("barearly");
		level.player switchToWeapon("barearly");
	}
	else if(getcvar("b2f_prime_us") == "13")
	{
		level.player giveWeapon("bar");
		level.player switchToWeapon("bar");
	}
	else if(getcvar("b2f_prime_us") == "14")
	{
		level.player giveWeapon("30calport");
		level.player switchToWeapon("30calport");
	}
	else if(getcvar("b2f_prime_us") == "15")
	{
		maps\_random_weapons::getaweapon_us(american_guns);
	}
}

getaweapon_de(german_guns)								// Select a primary weapon
{	
	if(getcvar("b2f_prime_de") == "1")
	{
		level.player giveWeapon("kar98k");
		level.player switchToWeapon("kar98k");
	}
	else if(getcvar("b2f_prime_de") == "2")
	{
		level.player giveWeapon("g41");
		level.player switchToWeapon("g41");
	}
	else if(getcvar("b2f_prime_de") == "3")
	{
		level.player giveWeapon("g43");
		level.player switchToWeapon("g43");
	}
	else if(getcvar("b2f_prime_de") == "4")
	{
		level.player giveWeapon("kar98k_scoped");
		level.player switchToWeapon("kar98k_scoped");
	}
	else if(getcvar("b2f_prime_de") == "5")
	{
		level.player giveWeapon("kar98k_sniper");
		level.player switchToWeapon("kar98k_sniper");
	}
	else if(getcvar("b2f_prime_de") == "6")
	{
		level.player giveWeapon("g43_sniper");
		level.player switchToWeapon("g43_sniper");
	}
	else if(getcvar("b2f_prime_de") == "7")
	{
		level.player giveWeapon("mp38");
		level.player switchToWeapon("mp38");
	}
	else if(getcvar("b2f_prime_de") == "8")
	{
		level.player giveWeapon("mp40");
		level.player switchToWeapon("mp40");
	}
	else if(getcvar("b2f_prime_de") == "9")
	{
		level.player giveWeapon("mp41");
		level.player switchToWeapon("mp41");
	}
	else if(getcvar("b2f_prime_de") == "10")
	{
		level.player giveWeapon("mp44");
		level.player switchToWeapon("mp44");
	}
	else if(getcvar("b2f_prime_de") == "11")
	{
		level.player giveWeapon("fg42earlynsc");
		level.player switchToWeapon("fg42earlynsc");
	}
	else if(getcvar("b2f_prime_de") == "12")
	{
		level.player giveWeapon("fg42nsc");
		level.player switchToWeapon("fg42nsc");
	}
	else if(getcvar("b2f_prime_de") == "13")
	{
		level.player giveWeapon("mg34port");
		level.player switchToWeapon("mg34port");
	}
	else if(getcvar("b2f_prime_de") == "14")
	{
		level.player giveWeapon("mg42port");
		level.player switchToWeapon("mg42port");
	}
	else if(getcvar("b2f_prime_de") == "15")
	{
		maps\_random_weapons::getaweapon_de(german_guns);
	}
}

getasidearm_ru(russian_secs)								// Select a secondary weapon
{	
	if(getcvar("b2f_sec_ru") == "1")
		level.player giveWeapon("nagant");
	else if(getcvar("b2f_sec_ru") == "2")
		level.player giveWeapon("tt30");
	else if(getcvar("b2f_sec_ru") == "3")
		level.player giveWeapon("ptrs41");
	else if(getcvar("b2f_sec_ru") == "4")
		level.player giveWeapon("panzerfaust");
	else if(getcvar("b2f_sec_ru") == "5")
		maps\_random_weapons::getasidearm_ru(russian_secs);
}

getasidearm_br(brit_secs)								// Select a secondary weapon
{	
	if(getcvar("b2f_sec_br") == "1")
		level.player giveWeapon("webley");
	else if(getcvar("b2f_sec_br") == "2")
		level.player giveWeapon("hp1935");
	else if(getcvar("b2f_sec_br") == "3")
		level.player giveWeapon("bazooka");
	else if(getcvar("b2f_sec_br") == "4")
		level.player giveWeapon("m1a1bazooka");
	else if(getcvar("b2f_sec_br") == "5")
		maps\_random_weapons::getasidearm_br(brit_secs);
}

getasidearm_us(american_secs)								// Select a secondary weapon
{	
	if(getcvar("b2f_sec_us") == "1")
		level.player giveWeapon("sw1917");
	else if(getcvar("b2f_sec_us") == "2")
		level.player giveWeapon("colt");
	else if(getcvar("b2f_sec_us") == "3")
		level.player giveWeapon("m1a1bazooka");
	else if(getcvar("b2f_sec_us") == "4")
		level.player giveWeapon("m9bazooka");
	else if(getcvar("b2f_sec_us") == "5")
		maps\_random_weapons::getasidearm_us(american_secs);
}

getasidearm_de(german_secs)								// Select a secondary weapon
{	
	if(getcvar("b2f_sec_de") == "1")
		level.player giveWeapon("luger");
	else if(getcvar("b2f_sec_de") == "2")
		level.player giveWeapon("p38");
	else if(getcvar("b2f_sec_de") == "3")
		level.player giveWeapon("panzerfaust");
	else if(getcvar("b2f_sec_de") == "4")
		level.player giveWeapon("ofenrohrschck");
	else if(getcvar("b2f_sec_de") == "5")
		maps\_random_weapons::getasidearm_de(german_secs);
}

getanade_ru(russian_nades)								// Select an explosive
{
	if(getcvar("b2f_nade_ru") == "1")
	{
		level.player giveWeapon("rgd-33russianfrag");
		level.player switchToOffhand("rgd-33russianfrag");	
	}
	else if(getcvar("b2f_nade_ru") == "2")
	{
		level.player giveWeapon("rgd-33russianatck");
		level.player switchToOffhand("rgd-33russianatck");
	}
	else if(getcvar("b2f_nade_ru") == "3")
	{
		level.player giveWeapon("molotovcoctail");
		level.player switchToOffhand("molotovcoctail");
	}
	else if(getcvar("b2f_nade_ru") == "4")
	{
		level.player giveWeapon("f1_russiangrenade");
		level.player switchToOffhand("f1_russiangrenade");
	}
	else if(getcvar("b2f_nade_ru") == "5")
		maps\_random_weapons::getanade_ru(russian_nades);
}

getanade_br(brit_nades)									// Select an explosive
{
	if(getcvar("b2f_nade_br") == "1")
	{
		level.player giveWeapon("mk1britishfrag");
		level.player switchToOffhand("mk1britishfrag");
	}
	else if(getcvar("b2f_nade_br") == "2")
	{
		level.player giveWeapon("mk1britishfrag");
		level.player switchToOffhand("mk1britishfrag");
	}
	else if(getcvar("b2f_nade_br") == "3")
	{
		level.player giveWeapon("no69britishatk");
		level.player switchToOffhand("no69britishatk");
	}
	else if(getcvar("b2f_nade_br") == "4")
	{
		level.player giveWeapon("gammon_grenade");
		level.player switchToOffhand("gammon_grenade");
	}
	else if(getcvar("b2f_nade_br") == "5")
		maps\_random_weapons::getanade_br(brit_nades);
}

getanade_us(american_nades)								// Select an explosive
{
	if(getcvar("b2f_nade_us") == "1")
	{
		level.player giveWeapon("fraggrenade");
		level.player switchToOffhand("fraggrenade");
	}
	else if(getcvar("b2f_nade_us") == "2")
	{
		level.player giveWeapon("fraggrenade");
		level.player switchToOffhand("fraggrenade");
	}
	else if(getcvar("b2f_nade_us") == "3")
	{
		level.player giveWeapon("m14thermite");
		level.player switchToOffhand("m14thermite");
	}
	else if(getcvar("b2f_nade_us") == "4")
	{
		level.player giveWeapon("satchel");
		level.player switchToOffhand("satchel");
	}
	else if(getcvar("b2f_nade_us") == "5")
		maps\_random_weapons::getanade_us(american_nades);
}

getanade_de(german_nades)								// Select an explosive
{
	if(getcvar("b2f_nade_de") == "1")
	{
		level.player giveWeapon("stielfraggranate");
		level.player switchToOffhand("stielfraggranate");
	}
	else if(getcvar("b2f_nade_de") == "2")
	{
		level.player giveWeapon("stielhandgranate");
		level.player switchToOffhand("stielhandgranate");
	}
	else if(getcvar("b2f_nade_de") == "3")
	{
		level.player giveWeapon("eihandgranate_39");
		level.player switchToOffhand("eihandgranate_39");
	}
	else if(getcvar("b2f_nade_de") == "4")
	{
		level.player giveWeapon("stielhandladungs");
		level.player switchToOffhand("stielhandladungs");
	}
	else if(getcvar("b2f_nade_de") == "5")
		maps\_random_weapons::getanade_de(german_nades);
}

getasmoke_ru(russian_smokes)								// Select a smoke
{
	if(getcvar("b2f_smoke_ru") == "1")
		level.player giveWeapon("smoke_grenade_russian");
	else if(getcvar("b2f_smoke_ru") == "2")
		level.player giveWeapon("smoke_grenade_russian");
	else if(getcvar("b2f_smoke_ru") == "3")
		level.player giveWeapon("smoke_grenade_russian");
	else if(getcvar("b2f_smoke_ru") == "4")
		level.player giveWeapon("smoke_grenade_russian");
	else if(getcvar("b2f_smoke_ru") == "5")
		maps\_random_weapons::getasmoke_ru(russian_smokes);
}

getasmoke_br(brit_smokes)								// Select a smoke
{
	if(getcvar("b2f_smoke_br") == "1")
		level.player giveWeapon("smoke_grenade_british");
	else if(getcvar("b2f_smoke_br") == "2")
		level.player giveWeapon("m18_gcol_smoke_grenade");
	else if(getcvar("b2f_smoke_br") == "3")
		level.player giveWeapon("m18_rcol_smoke_grenade");
	else if(getcvar("b2f_smoke_br") == "4")
		level.player giveWeapon("m18_ycol_smoke_grenade");
	else if(getcvar("b2f_smoke_br") == "5")
		maps\_random_weapons::getasmoke_br(brit_smokes);
}

getasmoke_us(american_smokes)								// Select a smoke
{
	if(getcvar("b2f_smoke_us") == "1")
		level.player giveWeapon("smoke_grenade_american");
	else if(getcvar("b2f_smoke_us") == "2")
		level.player giveWeapon("m18_gcol_smoke_grenade");
	else if(getcvar("b2f_smoke_us") == "3")
		level.player giveWeapon("m18_rcol_smoke_grenade");
	else if(getcvar("b2f_smoke_us") == "4")
		level.player giveWeapon("m18_ycol_smoke_grenade");
	else if(getcvar("b2f_smoke_us") == "5")
		maps\_random_weapons::getasmoke_us(american_smokes);
}

getasmoke_de(german_smokes)								// Select a smoke
{
	if(getcvar("b2f_smoke_de") == "1")
		level.player giveWeapon("smoke_grenade_german");
	else if(getcvar("b2f_smoke_de") == "2")
		level.player giveWeapon("smoke_grenade_german");
	else if(getcvar("b2f_smoke_de") == "3")
		level.player giveWeapon("nebelkerzgranate");
	else if(getcvar("b2f_smoke_de") == "4")
		level.player giveWeapon("nebelkerzgranate");
	else if(getcvar("b2f_smoke_de") == "5")
		maps\_random_weapons::getasmoke_de(german_smokes);
}


// zzz_b2f_weapon_fix: each nation keeps its own loadout choice (b2f_prime_us, b2f_sec_de, ...).
// A nation's setting starts out at choice 1 until it is changed in the menu.
init_nation_loadout_cvars()
{
	kinds = [];
	kinds[0] = "b2f_prime";
	kinds[1] = "b2f_sec";
	kinds[2] = "b2f_nade";
	kinds[3] = "b2f_smoke";
	nations = [];
	nations[0] = "us";
	nations[1] = "br";
	nations[2] = "ru";
	nations[3] = "de";
	for (i = 0; i < kinds.size; i++)
	{
		shared = "1";	// matches the picture the menu shows while a setting is unset
		for (j = 0; j < nations.size; j++)
		{
			name = kinds[i] + "_" + nations[j];
			if (getcvar(name) == "")
				setcvar(name, shared);
		}
	}

	// With silenced weapons switched off, move a saved Sten SD or De Lisle pick to the Sten or Enfield
	if (getcvar("b2f_silenced") != "1")
	{
		if (getcvar("b2f_prime_br") == "10")
			setcvar("b2f_prime_br", "9");
		else if (getcvar("b2f_prime_br") == "12")
			setcvar("b2f_prime_br", "1");
	}
}
