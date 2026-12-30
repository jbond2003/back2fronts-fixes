#include maps\_utility;
#include maps\_anim;
#include animscripts\utility;
#using_animtree("generic_human");

main()
{
level.campaign = "american";

	setCullFog (300, 3500, 25/256, 45/256, 48/256, 0.1);

	ambientPlay("ambient_angoville");

	maps\_load::main();
	maps\angoville_anim::main();
	maps\angoville_fx::main();

/*
	level.player takeallweapons();

	level.player giveWeapon("m1garand");
	level.player giveWeapon("colt");
	level.player giveWeapon("fraggrenade");
	level.player giveWeapon("smoke_grenade_american");

	level.player switchToWeapon("m1garand");
	level.player switchToOffhand("fraggrenade");

	level.player setViewmodel("xmodel/viewmodel_hands_cloth");
*/

	precacheshader("black");
	precacheString(&"ANGOVILLE_INTRO_1"); 
	precacheString(&"ANGOVILLE_INTRO_2"); 
	precacheString(&"ANGOVILLE_INTRO_3");
	precacheString(&"ANGOVILLE_INTRO_4");
	precacheString(&"ANGOVILLE_OBJ_FARM");
	precacheString(&"ANGOVILLE_OBJ_RADIO");
	precacheString(&"ANGOVILLE_OBJ_TRENCHES");
	precacheString(&"ANGOVILLE_OBJ_CAFE");
	precacheString(&"ANGOVILLE_OBJ_FRONT");
	precacheString(&"ANGOVILLE_OBJ_MAIN");
	precacheString(&"ANGOVILLE_OBJ_REGROUP");
	precacheString(&"ANGOVILLE_OBJ_DEFEND");

	precacheString(&"ANGOVILLE_WIRE");
	precacheString(&"ANGOVILLE_AMMO");
	precacheString(&"ANGOVILLE_AMMO2");

	precacheShader("objectiveA");
	precacheShader("objectiveB");
	precacheShader("objectiveC");

	level.explosion_startNotify["mortar1"] = "start_mortars1";
	level.explosion_stopNotify["mortar1"] = "stop_mortars1";
	
	level.explosion_startNotify["mortar2"] = "start_mortars2";
	level.explosion_stopNotify["mortar2"] = "stop_mortars2";

	level.explosion_startNotify["artillery1"] = "start_artillery1";
	level.explosion_stopNotify["artillery1"] = "stop_artillery1";

	level._effect["mortar1"] 		= loadfx("fx/explosions/mortarExp_mud.efx");
	level._effect["mortar2"] 		= loadfx("fx/explosions/mortarExp_mud.efx");
	level._effect["artillery1"] 		= loadfx("fx/explosions/artilleryExp_grass.efx");
	level._effectType["mortar1"]		= "mortar";
	level._effectType["mortar2"]		= "mortar";
	level._effectType["artillery1"]		= "artillery";
	level.mortar 				= level._effect["mortar"];

	thread chain_triggers();

	maps\_introscreen::introscreen_delay(&"ANGOVILLE_INTRO_1", &"ANGOVILLE_INTRO_2", &"ANGOVILLE_INTRO_3", &"ANGOVILLE_INTRO_4"); 

	thread actor_setup();
	thread kick_door();
	thread german_talk();
	thread intro_music();
	thread intro();
	thread farmguys_outside();
	thread gate();
	thread mortars1();
	thread player_hero();
	thread kill_trigger();
	thread wire();
	thread obj_radio();
	thread delete_rest_town();
	thread house_clear_talk();
//	thread weapons();								// Ammo refill from ally AI, disabled
	level.player freezecontrols(true);
}

kick_door()
	{
	thread naded();
	battleChatterOff( "allies" );
	battleChatterOff( "axis" );

	level.doortrig = getent ("doorkick", "targetname");

	thread throw_grenades();
	thread randall_orders();

	door_node = getnode ("door_node", "targetname");

	level.doortrig waittill("trigger",other);

	level.doorkicker = getent("doorkicker","targetname");
	level.doorkicker thread maps\_utility::magic_bullet_shield();
	level.doorkicker.goalradius = 4;
	level.doorkicker.animname = "doorkicker";
	level.doorkicker.anim_node = door_node;
	level.doorkicker notify ("stop friendly think");

	level.doorkicker.ignoreme = true;

	level maps\_anim::anim_reach_solo (level.doorkicker, "kickdoor", undefined, door_node);
	level.doorkicker pushPlayer (false);
	level waittill ("orders_said");
	door_node thread maps\_anim::anim_single_solo (level.doorkicker, "kickdoor");

	level.doorkicker waittillmatch ("single anim", "soundfx = kickdoor");

	door = getent ("door", "targetname");
	door playsound ("kickdoor");

	level notify ("door_almost_open");

	door rotateyaw(-90,.5,.2,.2);

	door connectpaths();

	level.doorkicker notify ("stop magic bullet shield");

	battleChatterOn( "allies" );
	battleChatterOn( "axis" );

	level notify ("door_is_open");

	level.doorkicker.ignoreme = false;

	level.doorkicker setgoalentity(level.player);
	}

throw_grenades()
	{
	level.doortrig waittill("trigger",other);
	node = getnode ("nade_node", "targetname");
	avoid = getnode ("avoid_node", "targetname");

	guy = getent ("nader","targetname");
	guy.animname = "grenade_guy";
	guy.anim_node = node;
	guy.grenadeawareness = 0;
	guy notify ("stop friendly think");
	guy thread maps\_utility::magic_bullet_shield();

	guy.goalradius = 4;
	guy setgoalnode (node);
	guy.dontavoidplayer = true;
	guy pushPlayer (true);
	guy waittill ("goal");	
	guy allowedstances ("crouch");

	level waittill ("door_is_open");
	
	wait .5;
	
	node thread anim_single_solo(guy, "grenade_throw_crouch");

	wait 1;
				
	nadeStart = guy gettagorigin("TAG_WEAPON_LEFT");	
	nadeEnd = getent("magic_grenade1","targetname");
	
	guy magicgrenade (nadeStart, nadeEnd.origin, 1.5);
	wait 0.05;

	guy.goalradius = 4;
	guy setgoalnode (avoid);

	wait .05;
	level notify ("grenades_thrown");
	guy notify ("stop magic bullet shield");
	
	wait 1.5;
	guy.grenadeawareness = 1;
	thread farmguys();
	
	wait 2;

	if(isalive(guy))
		{	
		guy allowedstances ("stand", "crouch", "prone");
		guy setgoalentity(level.player);
		guy.dontavoidplayer = false;
		guy pushPlayer (false);
		}
	level.farm_chain triggeron();
	} 

randall_orders()
	{
	orders_node = getnode ("farm_randall_node", "targetname");

	level.randall.animname = "randall";

	level.doortrig waittill("trigger",other);

	level.randall allowedstances ("stand");

	level.randall.goalradius = 4;
	level.randall setgoalnode (orders_node);

	level.randall waittill ("goal");

     	level.randall anim_single_solo(level.randall, "listen_up");
	wait 1;
    	level.randall anim_single_solo(level.randall, "on_my_command");
	wait 1.2;
    	level.randall anim_single_solo(level.randall, "ready");
	wait 1;
    	level.randall anim_single_solo(level.randall, "now");

	level notify ("orders_said");
	level waittill ("grenades_thrown");
	wait 1;
	level.randall anim_single_solo(level.randall, "go"); 

	thread obj_farm();

	level.randall setgoalentity(level.player); 
	level.randall allowedstances ("stand", "crouch", "prone");
	}

actor_setup()
	{
	level.randall = getent ("randall","targetname");
	level.randall thread maps\_utility::magic_bullet_shield();
	level.randall.rank = "allied_officer";
	level.randall.anim_disablePain = true;
	level.blake = getent ("blake","targetname");
	level.blake thread maps\_utility::magic_bullet_shield();
	level.blake.rank = "allied_officer";
	level.blake.anim_disablePain = true;
	level.braeburn = getent ("braeburn","targetname");
	level.braeburn thread maps\_utility::magic_bullet_shield();
	level.braeburn.rank = "allied_officer";
	level.braeburn.anim_disablePain = true;
	level.mccloskey = getent ("mccloskey","targetname");
	level.mccloskey thread maps\_utility::magic_bullet_shield();
	level.mccloskey.rank = "allied_officer";
	level.mccloskey.anim_disablePain = true;
	}

naded()
	{
	trig = getent ("radio_trig", "targetname");
	naded_node = getnode ("naded_node", "targetname");
	axis_naded = getent ("axis_naded", "targetname");

	trig triggeroff();

	level waittill ("door_almost_open");

	axis_naded stalingradspawn();
	axis_naded.grenadeawareness = 0;
	axis_naded.ignoreme = 1;
	axis_naded.goalradius = 4;
	}

german_talk()
	{
	trig = getent ("german_talk", "targetname");
  
	trig waittill ("trigger");      

	level playsoundinspace("bergstein_german_holedup1",(144, 520, 224));
	
	wait .5;
	
	level playsoundinspace("bergstein_german_holedup2",(144, 520, 224));
	
	wait .5;
	
	level playsoundinspace("bergstein_german_holedup3",(144, 520, 224));
	
	wait .5;
	
	level playsoundinspace("bergstein_german_holedup4",(144, 520, 224));

	maps\_utility::chain_off ("intro");
	}

chain_triggers()
	{
	level.moveup_chain = getent ("moveup", "targetname");
	level.moveup_chain triggeroff();
	level.farm_chain = getent ("assault_farm", "targetname");
	level.farm_chain triggeroff();
	level.gate_chain = getent ("gate_chain", "targetname");
	level.gate_chain triggeroff();
	level.trenches_chain = getent ("assault_trenches", "targetname");
	level.trenches_chain triggeroff();
	level.wire_chain = getent ("wire_chain", "targetname");
	level.wire_chain triggeroff();

	maps\_utility::chain_off ("leave_cafe");
	maps\_utility::chain_off ("leave_front_house");
	maps\_utility::chain_off ("leave_main_house");
	maps\_utility::chain_off ("regroup");
	maps\_utility::chain_off ("field1pos");
	maps\_utility::chain_off ("field2pos");
	maps\_utility::chain_off ("mainpos");
	}

move_up()
	{
	level.randall.animname = "randall";

     	level.randall anim_single_solo(level.randall, "move_up");
	}

	// Spawners

	farmguys()
	{
	spawners = getentarray("farm_guys", "targetname");
	for (i=0; i < spawners.size; i++ )
		{
		// if(isalive(spawners[i]))
			{
			spawners[i] stalingradspawn();
			wait 0.5;
			spawners[i].goalradius = 4;
			}
		}
		wait 1;
	}

	farmguys_outside()
	{
	trig = getent ("outside_spawners", "targetname");
	spawners = getentarray("outside_farm_guys", "targetname");
	trig waittill ("trigger");
	for (i=0; i < spawners.size; i++ )
		{
		// if(isalive(spawners[i]))
			{
			spawners[i] stalingradspawn();
			spawners[i].goalradius = 4;
			level notify ("farm_guys_spawned");
			}
		}
		maps\_utility::chain_off ("front_farm");
	}

	field_guys()
	{
	spawners = getentarray("field_guys", "targetname");
	for (i=0; i < spawners.size; i++ )
		{
		// if(isalive(spawners[i]))
			{
			spawners[i] stalingradspawn();
			}
		}
	}

	// Intro

	intro()
	{
	wait 1;
	aAllies = getaiarray("allies");
	intro_node = getnode ("intro", "targetname");
	for(i=0; i<aAllies.size; i++)
		{
			if(isdefined(aAllies[i].targetname) && aAllies[i].targetname != "randall")
			{	
				aAllies[i] allowedStances ("crouch");
				aAllies[i].dontavoidplayer = true;
			}
		}

	level.randall allowedStances ("stand");
	level.randall setgoalnode(intro_node);
	level.randall.goalradius = 16;
	level.randall.dontavoidplayer = true;
	level.randall pushPlayer (true);
	level.randall.animname = "randall";

	level.randall waittill ("goal");

	//DIALOGUE: "Sounds like we've got screaming meemies up ahead, but I couldn't make visual contact."
     	level.randall anim_single_solo(level.randall, "silotown_rnd_screamingmeemies");

	wait 0.25;

	//DIALOGUE: "All right. Move up, and wait for my signal."
	level.randall anim_single_solo(level.randall, "silotown_rnd_allrightmoveup");

	wait 0.5;

	level.randall.dontavoidplayer = false;
	level.moveup_chain triggeron();
	level.randall setgoalentity(level.player); 
	level.randall allowedstances ("stand", "crouch", "prone");
	level.player freezecontrols(false);
	level.randall pushPlayer (false);
	for(i=0; i<aAllies.size; i++)
		{
		
			if(isdefined(aAllies[i].targetname) && aAllies[i].targetname != "randall")
			{	
				aAllies[i] allowedStances ("stand", "crouch", "prone");
				aAllies[i].dontavoidplayer = false;
			}
		}


//	iprintlnbold (&"ANGOVILLE_AMMO");						// Ammo refill hint, disabled
//	wait 3;
	wait 0.1;
//	iprintlnbold (&"ANGOVILLE_AMMO2");						// Ammo refill hint, disabled
	}

	gate()
	{
	gate = getent ("gate", "targetname");
	trig = getent ("trig_gate", "targetname");

	trig triggeroff();

	level waittill ("obj1_completed");

	maps\_utility::chain_off ("farmhouse");

	trig triggeron();

	trig waittill ("trigger");

	gate rotateyaw(90,.8,.4,.4); 
	gate playsound ("gate_open");

	gate connectpaths();
     
	wait .10;

	level.gate_chain triggeron();
	trig delete();

	thread field_guys();
	thread support1();
	thread first_field_music();

	level.gate_chain waittill ("trigger");

	level.gate_chain triggeroff();
	}

	// Objectives
 
	obj_farm()									// Objective 1
	{
	objective_add(1, "active", &"ANGOVILLE_OBJ_FARM", (544, 336, 0));

	objective_current(1);

	level waittill ("farm_guys_spawned");

	aAxis = getaiarray("axis");

	wait 1;

	for (i=0; i < aAxis.size; i++ )
		{
		if(isAlive(aAxis[i]))
		aAxis[i] waittill("death");
		continue;
		}

	wait 1.5;
 
	objective_state (1, "done");

	level notify ("obj1_completed");

	wait 1;

	thread autoSaveByName ("obj1_completed");

	thread move_up();
	}

	obj_radio()									// Objective 2
	{
	trig = getent ("radio_trig", "targetname");
	start = getent ("obj2_trigger", "targetname");

	start waittill ("trigger");

	wait 7;
   
	objective_add(2, "active", &"ANGOVILLE_OBJ_RADIO", (16, -3808, -144));

	objective_current(2);

	thread call_in_arty();

	trig waittill ("trigger");
 
	objective_state (2, "done");

	maps\_utility::chain_off ("1st_field");

	level notify ("obj2_completed");
	}

	obj_trenches()									// Objective 3
	{
	objective_add(3, "active", &"ANGOVILLE_OBJ_TRENCHES", (1280, -5888, -288));

	objective_current(3);

	aAxis = getaiarray("axis");

	wait 1;

	for (i=0; i < aAxis.size; i++ )
		{
		if(isAlive(aAxis[i]))
		aAxis[i] waittill("death");
		continue;
		}

	wait 2; 

	objective_state (3, "done");

	level notify ("obj3_completed");

	maps\_utility::chain_off ("trenches");

	thread autoSaveByName ("obj3_completed");
	}

	obj_forest()									// Objective 4
	{
	clip = getent ("clip_main_assault", "targetname");
	trig = getent ("forest_trig4", "targetname");
	objective_add(4, "active", &"ANGOVILLE_OBJ_FOREST", (-2712, -8624, -160));

	objective_current(4);

	trig waittill ("trigger");

	wait 1;

	aAxis = getaiarray("axis");

	wait 1;

	for (i=0; i < aAxis.size; i++ )
		{
		if(isAlive(aAxis[i]))
		aAxis[i] waittill("death");
		continue;
		}
 
	objective_state (4, "done");

	level notify ("obj4_completed");

	thread autoSaveByName ("obj4_completed");

	maps\_utility::chain_off ("forest");

	thread town_edge_defenders();
	thread town_edge_defenders2();

	clip notsolid();
	clip connectpaths();

	thread support4();
	thread obj_cafe();
	thread obj_front_house();
	thread obj_main_house();
	thread mortars_main_assault();
	}
	
	// Mortars

	mortars1()
	{
	trig = getent ("artillery1_trig", "targetname");

	trig waittill ("trigger");

	thread mg_guys();
	thread trenches_defenders();

	thread maps\_mortar::generic_style("mortar1", .3, undefined, undefined, 500, 4000, undefined);

	level notify ("start_mortars1");
	wait 2;
	level.randall.animname = "randall";
     	level.randall anim_single_solo(level.randall, "mortars");
	wait 8;
	level notify ("stop_mortars1");
	}

	mortars_main_assault()
	{
	trig = getent ("trig_edge_town", "targetname");
	trig2 = getent ("trig_edge_town2", "targetname");

	trig waittill ("trigger");

	wait 1;

	thread maps\_mortar::generic_style("mortar2", .3, undefined, undefined, 500, 4000, undefined);

	level notify ("start_mortars2");
	wait 1;
	level.randall.animname = "randall";
     	level.randall anim_single_solo(level.randall, "mortars");
	wait 1;
	level.randall anim_single_solo(level.randall, "dont_stop");
	wait 2;
	level.randall anim_single_solo(level.randall, "keep_moving");

	thread mg_talk();
     
	trig2 waittill ("trigger");

	wait 5;

	level notify ("stop_mortars2");
	}

	// Artillery

	call_in_arty()
	{
	trig = getent ("radio_trig", "targetname");
	radio = getent ("radio", "targetname");
     
	trig triggeron();

	trig waittill ("trigger");
	trig delete();  

	level.player playsound ("duhocassault_bra_radioslugger");

	wait 9;    

	radio playsound(level.scrsound["eldaba_hqr_broadsword"]);

	wait 5;

	thread maps\_utility::playSoundinSpace("distant_artillery_barrage1", level.player.origin);

	earthquake(0.15, 4.5, level.player.origin, 1000);
	wait 3;
	thread maps\_utility::playSoundinSpace("distant_artillery_barrage2", level.player.origin);

	thread artillery1();

	earthquake(0.15, 4.5, level.player.origin, 1000);
	wait 3;
	thread maps\_utility::playSoundinSpace("distant_artillery_barrage3", level.player.origin);

	earthquake(0.15, 4.5, level.player.origin, 1000);
	}

	artillery1()
	{
	flak = getent ("flak", "targetname");
	flak_d = getent ("flak_d", "targetname");

	flak_d hide();

	thread maps\_mortar::generic_style("artillery1", .3, undefined, undefined, 500, 6000, undefined);

	level notify ("artillery_incoming");
	level notify ("start_artillery1");
	earthquake(0.4, 15, level.player.origin, 1000);
	wait 10;
	flak delete();
	flak_d show();
	playfx(level._effect["flak_exp"], flak_d.origin);  
	wait 2;
	level notify ("kill_mgs");
	wait 3;      
	level notify ("stop_artillery1");

	level notify ("artillery1_done");

	thread smoke();

	thread support2();

	wait 1;

	level.trenches_chain triggeron();

	thread autoSaveByName ("obj2_completed");
     
	thread obj_trenches();
	}

	// Player kill, if the player is assaulting the trenches before the artillery is over

	player_hero()
	{
	trig = getent ("kill_player", "targetname");

	trig waittill ("trigger");

	thread playsoundinspace("bullet_large_flesh", level.player.origin);

	level.player doDamage(level.player.health + 1, level.player.origin);
	}

	kill_trigger()
	{
	trig = getent ("kill_player", "targetname");

	level waittill ("artillery1_done");

	trig delete();
	}

	// Music

	intro_music()
	{
		if(getCvarInt("b2f_music") != 0)
		{
			musicplay("angoville_intro_music");
			level waittill ("door_is_open");
			musicstop(8);
		}
	}
	first_field_music()
	{
		if(getCvarInt("b2f_music") != 0)
		{
			musicplay("angoville_first_field_music");
			level waittill ("artillery_incoming");
			musicstop(2);
		}
	}
	outro_music()
	{
		if(getCvarInt("b2f_music") != 0)
			musicplay("angoville_victory_music");
		wait 3;
		thread endgame();		// zzz_b2f_weapon_fix: end the mission even when music is off (1.1 fix 8)
	}

	// Reinforcements
	support1()
	{
	aAllied = getaiarray("allies");
	spawners = getentarray("reinforcements1", "targetname");
	for (i=0; i < spawners.size; i++ )
		{
		if(aAllied.size < 7)
			{
			spawners[i] stalingradspawn();
			}
		}
	}

	support2()
	{
	aAllied = getaiarray("allies");
	spawners = getentarray("reinforcements2", "targetname");
	for (i=0; i < spawners.size; i++ )
		{
		if(aAllied.size < 7)
			{
			spawners[i] stalingradspawn();
			}
		}
	}

	support3()
	{
	aAllied = getaiarray("allies");
	spawners = getentarray("reinforcements3", "targetname");
	for (i=0; i < spawners.size; i++ )
		{
		if(aAllied.size < 7)
			{
			spawners[i] stalingradspawn();
			}
		}
	}

	support4()
	{
	aAllied = getaiarray("allies");
	spawners = getentarray("reinforcements4", "targetname");
	for (i=0; i < spawners.size; i++ )
		{
		if(aAllied.size < 7)
			{
			spawners[i] stalingradspawn();
			}
		}
	}

	support_town()
	{
	aAllied = getaiarray("allies");
	spawners = getentarray("reinforcements_town", "targetname");
	for (i=0; i < spawners.size; i++ )
		{
		if(aAllied.size < 7)
			{
			spawners[i] dospawn();
			}
		}
	}

	// Trenches

	mg_guys()
	{
	mg_guys = getentarray ("mg_trenches", "targetname");
	gunner1 = getent ("mg_gunner1", "script_noteworthy");
	gunner2 = getent ("mg_gunner2", "script_noteworthy");
	gunner3 = getent ("mg_gunner3", "script_noteworthy");

	for (i=0; i < mg_guys.size; i++ )
		{
		mg_guys[i] stalingradspawn();
		mg_guys[i] thread maps\_utility::magic_bullet_shield();
		mg_guys[i].anim_disablepain = true;
		mg_guys[i].ignoreme = true;
		}

	level waittill ("kill_mgs"); 

	if(isalive(gunner1))
		{
		gunner1.health = 200;
		wait 0.5; 
		gunner1 doDamage(gunner1.health + 1, gunner1.origin);
		}
	if(isalive(gunner2))
		{
		gunner2.health = 200;
		wait 0.5; 
		gunner2 doDamage(gunner2.health + 1, gunner2.origin);
		}
	if(isalive(gunner3))
		{
		gunner3.health = 200;
		wait 0.5; 
		gunner3 doDamage(gunner3.health + 1, gunner3.origin);
		}
	}

	trenches_defenders()
	{
	spawners = getentarray("trenches_defenders", "targetname");
	for (i=0; i < spawners.size; i++ )
		{
		// if(isalive(spawners[i]))
			{
			spawners[i] stalingradspawn();
			spawners[i].goalradius = 4;
			}
		}
	}

	smoke()
	{
	nade1 = getent ("smoke1", "targetname");
	nade2 = getent ("smoke2", "targetname");
	playfx(level._effect["smoke_nade"], nade1.origin);  
	wait 0.5;
	playfx(level._effect["smoke_nade"], nade2.origin);  
	}

	// Cut Barbedwire

	wire()
	{
	trig = getent ("wire_trig", "targetname");
	intact = getent ("wire_intact", "targetname");
	cut1 = getent ("wire_cut1", "targetname");
	cut2 = getent ("wire_cut2", "targetname");
	clip = getent ("wire_clip", "targetname");
	sound = getent ("wire_sound", "targetname");

	trig triggeroff();
	cut1 hide();
	cut2 hide();
	clip solid();
	
	level waittill ("obj3_completed");

	trig triggeron();

	wait 1;

	iprintlnbold (&"ANGOVILLE_WIRE");

	trig waittill ("trigger");

	sound playsound ("tankhunt_wirerepair");
	intact delete();
	cut1 show();
	cut2 show();
	clip notsolid();
	clip connectpaths();
	trig delete();

	level.wire_chain triggeron();

	thread forest_guys1();
	thread forest_guys2();
	thread forest_guys3();
	thread forest_guys4();
	thread support3();
	
	thread obj_forest();
	}

	// Forest

	forest_guys1()
	{
	spawners = getentarray("forest_guys1", "targetname");
	for (i=0; i < spawners.size; i++ )
		{
		// if(isalive(spawners[i]))
			{
			spawners[i] stalingradspawn();
			}
		}
	}

	forest_guys2()
	{
	trig = getent ("forest_trig2", "targetname");
	spawners = getentarray("forest_guys2", "targetname");
	trig waittill ("trigger");
	for (i=0; i < spawners.size; i++ )
		{
		// if(isalive(spawners[i]))
			{
			spawners[i] stalingradspawn();
			}
		}
	}

	forest_guys3()
	{
	trig = getent ("forest_trig3", "targetname");
	spawners = getentarray("forest_guys3", "targetname");
	trig waittill ("trigger");
	for (i=0; i < spawners.size; i++ )
		{
		// if(isalive(spawners[i]))
			{
			spawners[i] stalingradspawn();
			}
		}
	}

	forest_guys4()
	{
	trig = getent ("forest_trig4", "targetname");
	spawners = getentarray("forest_guys4", "targetname");
	trig waittill ("trigger");
	for (i=0; i < spawners.size; i++ )
		{
		// if(isalive(spawners[i]))
			{
			spawners[i] stalingradspawn();
			}
		}
	}

	// Assault on the town, main assault

	town_edge_defenders()
	{
	trig = getent ("trig_edge_town", "targetname");
	spawners = getentarray("edge_town_guys", "targetname");
	level.mg_naded = getent ("mg_naded", "script_noteworthy");
	level.nuke_mg = getent ("nuke_mg", "targetname");
	level.nuke_mg triggeroff();
	trig waittill ("trigger");
	thread mortars_main_assault();
	for (i=0; i < spawners.size; i++ )
		{
		// if(isalive(spawners[i]))
			{
			spawners[i] stalingradspawn();
			}
		}
	}

	town_edge_defenders2()
	{
	trig = getent ("trig_edge_town2", "targetname");
	spawners = getentarray("edge_town_guys2", "targetname");
	trig waittill ("trigger");
	for (i=0; i < spawners.size; i++ )
		{
		// if(isalive(spawners[i]))
			{
			spawners[i] stalingradspawn();
			thread nade_mg_upper();
			thread town_spawners();
			}
		}
	maps\_utility::chain_off ("main_field");
	}

	nade_mg_upper()
	{
	node = getnode ("mg_nade_node", "targetname");
	spawners = getentarray("edge_town_guys2", "targetname");

	wait 5;

	level.randall.animname = "randall";
	level.randall.anim_node = node;
	level.randall.grenadeawareness = 0;
	level.randall notify ("stop friendly think");
	level.randall.ignoreme = true;

	wait 0.5;

	level.randall.goalradius = 4;
	level.randall setgoalnode (node);
	level.randall.dontavoidplayer = true;
	level.randall pushPlayer (true);
	level.randall waittill ("goal");	
	level.randall allowedstances ("stand");

	for (i=0; i < spawners.size; i++ )
		{
		spawners[i].ignorme = 1;
		}

	level.nuke_mg triggeron();
	node thread anim_single_solo(level.randall, "nade_throw");

	wait 1.5;
				
	nadeStart = level.randall gettagorigin("TAG_WEAPON_RIGHT");	
	nadeEnd = getent("magic_grenade2","targetname");
	
	level.randall magicgrenade (nadeStart, nadeEnd.origin, 1.5);
	
	level.randall allowedstances ("stand", "crouch", "prone");
	level.randall setgoalentity(level.player);
	level.randall.dontavoidplayer = false;
	level.randall pushPlayer (false);
	level.randall.grenadeawareness = 1;
	level.randall.ignoreme = false;
	} 

	mg_talk()
	{
	level.mccloskey.animname = "mccloskey";

	wait 2;
	
	level.mccloskey anim_single_solo(level.mccloskey, "look_out");
	}

	// Inside town

	town_spawners()
	{
	thread cafe_guys();
	thread cafe_guys_up();
	thread runup_guys();
	thread front_house_guys();
	thread front_house_guys_1_floor();
	thread front_house_guys_top_floor();
	thread main_house();
	thread main_house_sidehouse();
	thread main_house_top_floor();
	thread mg_protectors();
	}

	cafe_guys()
	{
	trig = getent ("cafe_trig", "targetname");
	spawners = getentarray("cafe_guys", "targetname");
	trig waittill ("trigger");
	for (i=0; i < spawners.size; i++ )
		{
		// if(isalive(spawners[i]))
			{
			spawners[i] dospawn();
			spawners[i].goalradius = 16;
			}
		}
	}

	cafe_guys_up()
	{
	trig = getent ("cafe_up_trig", "targetname");
	spawners = getentarray("cafe_guys_up", "targetname");
	trig waittill ("trigger");
	thread support_town();
	for (i=0; i < spawners.size; i++ )
		{
		// if(isalive(spawners[i]))
			{
			spawners[i] dospawn();
			}
		}
	}

	runup_guys()
	{
	trig = getent ("runup_trig", "targetname");
	spawners = getentarray("runup_guys", "targetname");
	trig waittill ("trigger");
	for (i=0; i < spawners.size; i++ )
		{
		// if(isalive(spawners[i]))
			{
			spawners[i] dospawn();
			}
		}
	}

	front_house_guys()
	{
	trig = getent ("front_house_trig", "targetname");
	spawners = getentarray("front_house_guys", "targetname");
	trig waittill ("trigger");
	for (i=0; i < spawners.size; i++ )
		{
		// if(isalive(spawners[i]))
			{
			spawners[i] dospawn();
			spawners[i].goalradius = 16;
			}
		}
	}

	front_house_guys_1_floor()
	{
	trig = getent ("front_house_trig_1_floor", "targetname");
	spawners = getentarray("front_house_guys_1_floor", "targetname");
	trig waittill ("trigger");
	for (i=0; i < spawners.size; i++ )
		{
		// if(isalive(spawners[i]))
			{
			spawners[i] dospawn();
			spawners[i].goalradius = 16;
			}
		}
	}

	front_house_guys_top_floor()
	{
	trig = getent ("front_house_trig_top", "targetname");
	spawners = getentarray("front_house_guys_top", "targetname");
	trig waittill ("trigger");
	for (i=0; i < spawners.size; i++ )
		{
		// if(isalive(spawners[i]))
			{
			spawners[i] dospawn();
			spawners[i].goalradius = 16;
			}
		}
	}

	main_house()
	{
	trig = getent ("main_house_trig", "targetname");
	spawners = getentarray("main_house_guys", "targetname");
	trig waittill ("trigger");
	for (i=0; i < spawners.size; i++ )
		{
		// if(isalive(spawners[i]))
			{
			spawners[i] dospawn();
			level notify ("main_house_spawned");
			spawners[i].goalradius = 16;
			}
		}
	}

	main_house_sidehouse()
	{
	trig = getent ("main_house_sidehouse_trig", "targetname");
	spawners = getentarray("main_house_sidehouse_guys", "targetname");
	trig waittill ("trigger");
	for (i=0; i < spawners.size; i++ )
		{
		// if(isalive(spawners[i]))
			{
			spawners[i] dospawn();
			level notify ("side_house_spawned");
			spawners[i].goalradius = 16;
			}
		}
	}

	main_house_top_floor()
	{
	trig = getent ("main_house_top_floor_trig", "targetname");
	spawners = getentarray("main_house_top_floor_guys", "targetname");
	trig waittill ("trigger");
	for (i=0; i < spawners.size; i++ )
		{
		// if(isalive(spawners[i]))
			{
			spawners[i] dospawn();
			level notify ("main_house_top_floor_spawned");
			spawners[i].goalradius = 16;
			}
		}
	}

	mg_protectors()
	{
	trig = getent ("mg_protectors_trig", "targetname");
	spawners = getentarray("mg_protectors", "targetname");
	trig waittill ("trigger");
	for (i=0; i < spawners.size; i++ )
		{
		// if(isalive(spawners[i]))
			{
			spawners[i] dospawn();
			spawners[i].goalradius = 16;
			}
		}
	}

	road_runners()
	{
	spawners = getentarray("road_runners", "targetname");
	for (i=0; i < spawners.size; i++ )
		{
		if(isalive(spawners[i]))
			{
			spawners[i] dospawn();
			wait 1;
			}
		}
	}

	house_clear_talk()
	{
	level waittill_any ("obj_cafe_completed", "obj_front_completed", "obj_main_completed", undefined, undefined);
	level.randall.animname = "randall";
    	level.randall anim_single_solo(level.randall, "house_clear1");
	}

	// Town objectives

	obj_cafe()									// Objective 5
	{
	trig = getent ("cafe_up_trig", "targetname");
	objective_add(5, "active", &"ANGOVILLE_OBJ_CAFE", (-4256, -14288, -160));
	objective_icon(5, "objectiveA");

	objective_additionalcurrent(5,6,7); 

	trig waittill ("trigger");

	wait 1;

	cafe = getentarray ("cafe_guys", "script_noteworthy");

	for (i=0; i < cafe.size; i++ )
		{
		if(isAlive(cafe[i]))
		cafe[i] waittill("death");
		continue;
		}

	objective_state (5, "done");

	level notify ("obj_cafe_completed");

	maps\_utility::chain_off ("cafe");
	maps\_utility::chain_on ("leave_cafe");

	level notify ("obj5_completed");

	thread autoSaveByName ("obj5_completed");
	}

	obj_front_house()								// Objective 6
	{
	trig = getent ("front_house_trig_top", "targetname");
	objective_add(6, "active", &"ANGOVILLE_OBJ_FRONT", (-3472, -13176, -160));
	objective_icon(6, "objectiveB");

	objective_additionalcurrent(5,6,7); 

	trig waittill ("trigger");

	wait 1;

	front = getentarray ("front_house_guys", "script_noteworthy");

	for (i=0; i < front.size; i++ )
		{
		if(isAlive(front[i]))
		front[i] waittill("death");
		continue;
		}

	wait 1;
 
	objective_state (6, "done");

	thread road_runners();

	wait 1;

	level notify ("obj_front_completed");

	wait 1;

	maps\_utility::chain_off ("front_house");
	maps\_utility::chain_on ("leave_front_house");

	thread autoSaveByName ("obj6_completed");
	}

	obj_main_house()								// Objective 7
	{
	trig = getent ("front_house_trig_top", "targetname");
	objective_add(7, "active", &"ANGOVILLE_OBJ_MAIN", (-2920, -14392, -160));
	objective_icon(7, "objectiveC");

	objective_additionalcurrent(5,6,7); 

	thread delete_rest_town();

	level waittill_multiple ("main_house_spawned", "side_house_spawned", "main_house_top_floor_spawned", undefined, undefined);

	wait 1;

	main = getentarray ("main_house_guys", "script_noteworthy");

	for (i=0; i < main.size; i++ )
		{
		if(isAlive(main[i]))
		main[i] waittill("death");
		continue;
		}

	objective_state (7, "done");

	level notify ("obj_main_completed");

	maps\_utility::chain_off ("main_house");
	maps\_utility::chain_on ("leave_main_house");

	thread autoSaveByName ("obj7_completed");
	}

	obj_regroup()									// Objective 8
	{
	speaker = getent ("speaker_defend_angoville", "targetname");
	level.randall.animname = "randall";

	level.randall anim_single_solo(level.randall, "regroup");

	maps\_utility::chain_on ("regroup");
	trig = getent ("regroup_trig", "targetname");
	objective_add(8, "active", &"ANGOVILLE_OBJ_REGROUP", (-3584, -13768, -160));

	objective_current(8);

	aAllies = getaiarray("allies");

	for(i=0; i<aAllies.size; i++)
		{
		if(isdefined(aAllies[i].targetname))
			{	
			aAllies[i] allowedStances ("stand");
			}
		}

	trig waittill ("trigger");
 
	objective_state (8, "done");

	thread autoSaveByName ("obj8_completed");

	maps\_utility::chain_off ("regroup");

	for(i=0; i<aAllies.size; i++)
		{	
		aAllies[i] allowedStances ("stand", "crouch", "prone");
		}

	playSoundinSpace("angoville_defend_countatkannounce1", speaker.origin);

	maps\_utility::chain_on ("field1pos");

	wait 3;

	thread field1_guys();
	thread obj_defend();
	}

	obj_defend()									// Objective 9
	{
	objective_add(9, "active", &"ANGOVILLE_OBJ_DEFEND", (-2920, -14392, -160));

	objective_current(9);  

	level waittill_multiple ("field1 repelled", "field2 repelled", "main road repelled", undefined, undefined);

	aAxis = getaiarray("axis");

	wait 0.5;

	for (i=0; i < aAxis.size; i++ )
		{
		if(isAlive(aAxis[i]))
		aAxis[i] delete();
		continue;
		}

	wait 2;

	thread outro_music();

	objective_state (9, "done");   
	} 

	delete_rest_town()
	{
	level waittill_multiple ("obj_cafe_completed", "obj_front_completed", "obj_main_completed", undefined, undefined);

	wait 1;

	aAxis = getaiarray("axis");

	for (i=0; i < aAxis.size; i++ )
		{
		if(isAlive(aAxis[i]))
		aAxis[i] delete();
		continue;
		}

	thread obj_regroup();
	thread kill_chains_town();
	}

	// Friendly chain stuff, rest of town

	kill_chains_town()
	{
	maps\_utility::chain_off ("leave_cafe");
	maps\_utility::chain_off ("leave_front_house");
	maps\_utility::chain_off ("leave_main_house");
	maps\_utility::chain_off ("rest_town");
	}

	// Ammo refill from ally AI, disabled
/*
	ammo()
	{
	self endon("death");
	while(isAlive(self))
		{
		dist = distance(self.origin,level.player.origin);
		if (dist < 100)
			{
			while(distance(level.player.origin, self.origin) < 100 && isAlive(level.player) && level.player useButtonPressed())
				{
				level.player giveMaxAmmo("m1garand");
				level.player giveMaxAmmo("colt");
				self playsound ("ammo_give");
				wait 1;
				}
			}
			wait(1);
		}
	}

	weapons()
	{
	if(level.player hasweapon("m1garand"))
		{
     		if(level.player hasweapon("colt"))
			{ 
	 		level notify ("weapons_are_oke");
			level.randall thread ammo();
			level.blake thread ammo();
			level.mccloskey thread ammo();
			level.braeburn thread ammo();
			}
		}
	}
*/

	// Counterattack

	field1_guys()
	{ 
	spawners = getentarray("field1_guys", "targetname");
	level thread maps\_spawner::spawnerflood_spawn (spawners);
	for (i=0; i < spawners.size; i++ )
		{
		//if(isalive(spawners[i]))
			{
			spawners[i] stalingradspawn();
			}
		}
	level thread killcount(spawners,4,0,100,"field1 repelled");
	level waittill("field1 repelled");
	level thread array_thread(spawners,::set_count,0);

	maps\_utility::chain_on ("field2pos");

	wait 2;

	thread field2_guys();
	}

	field2_guys()
	{ 
	spawners = getentarray("field2_guys", "targetname");
	level thread maps\_spawner::spawnerflood_spawn (spawners);
	for (i=0; i < spawners.size; i++ )
		{
		//if(isalive(spawners[i]))
			{
			spawners[i] stalingradspawn();
			}
		}
	level thread killcount(spawners,4,0,100,"field2 repelled");
	level waittill("field2 repelled");
	level thread array_thread(spawners,::set_count,0);

	maps\_utility::chain_on ("mainpos");

	wait 1;

	thread main_road_guys();
	}

	main_road_guys()
	{
	spawners = getentarray("main_road_guys", "targetname");
	level thread maps\_spawner::spawnerflood_spawn (spawners);
	for (i=0; i < spawners.size; i++ )
		{
		//if(isalive(spawners[i]))
			{
			spawners[i] stalingradspawn();
			}
		}
	level thread killcount(spawners,4,0,100,"main road repelled");
	level waittill("main road repelled");
	level thread array_thread(spawners,::set_count,0);
	}

// Counterattack count system

killcount(spawners,kills,mintime,timeout,notify_string)
{
	level endon(notify_string);

	mintime = gettime() + (mintime * 1000);

	counter = spawnstruct();
	counter.count = 0;
	counter.notify_string = notify_string;

	level thread killcount_timeout(notify_string,timeout);
	array_thread(spawners, ::killcount_spawn_wait, counter);

	while (true)
	{
		counter waittill("player kill");
		if (counter.count >= kills)
		{
			if (gettime() > mintime)
			{
				level notify(notify_string);
				break;
			}
		}
	}
}

killcount_timeout(notify_string,timeout)
{
	level endon(notify_string);
	if (isdefined(timeout))
	{
		time = int(timeout/3);
		wait time;
		level thread autoSaveByName("halftime");
		wait time;
		level thread autoSaveByName("halftime");
		wait time;
		level notify(notify_string);
	}
}

killcount_spawn_wait(counter)
{
	level endon(counter.notify_string);

	while (true)
	{
		self waittill("spawned",ai);
		if (spawn_failed(ai))
			continue;
		ai thread killcount_death_wait(counter);
	}
}

killcount_death_wait(counter)
{
	level endon(counter.notify_string);

	self waittill("death",ent);
	if (ent == level.player)
	{
		counter.count++;
		counter notify("player kill");
	}
}

set_count(count)
{
	self.count = count;
}

endgame()
{
//setCvar("ui_victoryquote", "@VICTORYQUOTE_BETTER_TO_FIGHT_FOR_SOMETHING");
//setsavedcvar("ui_nextmission","3");
//missionSuccess("training", false);
maps\_endmission::nextmission();							// Next map
}
