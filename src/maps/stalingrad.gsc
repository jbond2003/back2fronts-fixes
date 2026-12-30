#include maps\_utility;
#include maps\_anim;
#using_animtree("generic_human");

main()
{
level.campaign = "russian";

////LOAD MAIN FILES////

maps\_truck::main("xmodel/vehicle_opel_blitz_woodland");
maps\stalingrad_fx::main();
maps\stalingrad_amb::main();
maps\stalingrad_anim::main();
maps\_load::main();

////ENVIRONMENT////

setEnvironment ("cold");
//setExpFog(0.00063, .58, .57, .57, 0);
setExpFog(.00013, .57, .57 , .58, 0);

////PRECACHING////

level.axis_accuracy = 1;
precacheShellshock("default");
precacheModel("xmodel/vehicle_condor");
precacheModel("xmodel/vehicle_he111_flying");	// zzz_b2f_weapon_fix: 1.1 fix 5
precacheshader("black");
precacheShader("hudStopwatch");
precacheShader("hudStopwatchNeedle");
precachestring(&"STALINGRAD_INTRO_1");
precachestring(&"STALINGRAD_INTRO_2");
precachestring(&"STALINGRAD_INTRO_3");
precachestring(&"STALINGRAD_INTRO_4");
precacheString(&"STALINGRAD_OBJ_OFFICER");
precacheString(&"STALINGRAD_OBJ_DOCUMENTS");
precacheString(&"STALINGRAD_OBJ_MEET");
precacheString(&"STALINGRAD_OBJ_PROTECT");
precacheString(&"STALINGRAD_OBJ_SNIPERS");
precacheString(&"STALINGRAD_OBJ_TRUCK");
precacheString(&"STALINGRAD_OBJ_POSITION");
precacheString(&"STALINGRAD_OBJ_OFFICER1");
precacheString(&"STALINGRAD_OBJ_OFFICER2");
precacheString(&"STALINGRAD_OBJ_OFFICER3");
precacheString(&"STALINGRAD_OBJ_DEFEND");
precacheString(&"STALINGRAD_REGROUP");
precacheString(&"STALINGRAD_OBJ_ATTACK");
precacheString(&"STALINGRAD_OBJ_PLANES");


////ENTITIES////

level.document = getent("document","script_noteworthy");
level.document hide();
level.clip_square = getent("clip_square","script_noteworthy");
level.clip_square hide();
level.smokegrenade = loadfx("fx/smoke/smoke_grenade_duhoc_40sec.efx");


////TRIGGERS////

level.dmg_trig = getent("train_damage","targetname");
level.dmg_trig triggeroff();
level.flood_trig = getent("flood","script_noteworthy");
level.flood_trig triggeroff();


////PLAYER SETUP////
/*     
level.player takeallweapons();

level.player giveWeapon("mosin_nagant_sniper");
level.player giveWeapon("tt30");

level.player switchToWeapon("mosin_nagant_sniper");

level.player setViewmodel("xmodel/viewmodel_hands_russian");
*/

////INTRO SCREEN////

maps\_introscreen::introscreen_delay(&"STALINGRAD_INTRO_1", &"STALINGRAD_INTRO_2", &"STALINGRAD_INTRO_3", &"STALINGRAD_INTRO_4");


////MORTARS SETUP////

level.explosion_startNotify["mortar"] 	= "start_mortars";
level.explosion_stopNotify["mortar"] 	= "stop_mortars";
level.explosion_startNotify["mortar2"] 	= "start_mortars2";
level.explosion_stopNotify["mortar2"] 	= "stop_mortars2";
level.explosion_startNotify["mortar3"] 	= "start_mortars3";
level.explosion_stopNotify["mortar3"] 	= "stop_mortars3";
level._effect["mortar"] 		= loadfx ("fx/explosions/eldaba_boat_explosion.efx");
level._effect["mortar2"] 		= loadfx ("fx/explosions/eldaba_boat_explosion.efx");
level._effect["mortar3"] 		= loadfx ("fx/explosions/eldaba_boat_explosion.efx");
level._effectType["mortar"]		= "bomb";
level._effectType["mortar2"]		= "artillery";
level._effectType["mortar3"]		= "mortar";
level.mortar 				= level._effect["mortar"];


////THREADS////

thread zubov_setup();
thread lieutenant_setup();
thread victor_setup();
thread romanenko_setup();
thread officer();
//thread truck_soldiers_setup();
thread sewer_dust();
thread sewer_grid();
thread sewer_talk1();
thread sewer_talk2();
thread door1();
thread door2();
thread truck2();
//thread weapon_reset();
thread garage();
thread sniper_sound1();
thread sniper_sound2();
thread sniper_sound3();
thread sniper_sound4();
thread sniper_sound5();
thread mission_failure();
thread ignore();
thread garage_germans();
thread hole1_germans();
thread hole2_germans();
thread factory_germans();
thread truck_talker_trigger();
thread truck_ride();
thread truck_germans();
thread truck_crash_sound();
thread truck_horn();
thread exploder9();
thread exploder10();
thread exploder11();
thread exploder12();
thread trigger_hurt_square();

}




////////////////////////**** ACTORS SETUP ****////////////////////////



officer()
{

officer_clip = getent("officer_clip", "targetname");
officer_clip solid();
snipers_clip = getent("snipers_clip", "targetname");
snipers_clip solid();
level.officer = getent("officer_chair", "targetname");
level.officer.animname = "officer";
chair_node = getnode ("chair_node", "targetname");
chair_node  thread maps\_anim::anim_loop_solo (level.officer, "sit");
thread objective_1();
trig = getent("officer_damage","targetname");
trig waittill("trigger");
chair_node thread maps\_anim::anim_single_solo (level.officer, "sitdeath");
level.officer dodamage(level.officer.health+1000,level.officer.origin);
level.officer notify ("death");
officer_clip delete();

}


romanenko_setup()									// Pvt. Romanenko
{

level.romanenko = getent("romanenko", "script_noteworthy");
level.romanenko.animname = "romanenko";
level.romanenko.rank = "allied_officer";
level.romanenko.anim_disablePain = true;
level.romanenko thread magic_bullet_shield();
level.romanenko.ignoreme = true;
level.romanenko pushPlayer(true);

}


zubov_setup()										// Mjr. Zubov
{

level.zubov = getent("zubov", "script_noteworthy");
level.zubov.animname = "zubov";
level.zubov.rank = "allied_officer";
level.zubov.anim_disablePain = true;
level.zubov thread magic_bullet_shield();
level.zubov pushPlayer(true);

}


victor_setup()										// Pvt. Koslov
{

level.victor = getent("victor", "script_noteworthy");
level.victor.animname = "victor";
level.victor.rank = "allied_officer";
level.victor.anim_disablePain = true;
level.victor thread magic_bullet_shield();
level.victor pushPlayer(true);
thread lieutenant_talk();

}


lieutenant_setup()									// Lt. Kirilov
{
level.lieutenant = getent("lieutenant", "script_noteworthy");
level.lieutenant.animname = "lieutenant";
level.lieutenant.rank = "allied_officer";
level.lieutenant.anim_disablePain = true;
level.lieutenant thread magic_bullet_shield();
level.lieutenant pushPlayer(true);

}

truck_soldiers_setup()
{

ai = getaiarray("allies");
	for (i=0;i<ai.size;i++)
	{
//	ai[i] thread magic_bullet_shield();
	ai[i]allowedstances("stand");							// Truck anim fix
	}
}
/*
weapon_reset()
{

trig = getent("weapon_reset","targetname");
trig waittill("trigger");
level.player takeallweapons(); 
level.player giveWeapon("mosin_nagant_sniper"); 
level.player giveWeapon("tt30"); 
level.player switchToWeapon("mosin_nagant_sniper");

}

weapon_reset2()
{

level.player takeallweapons(); 
level.player giveWeapon("mosin_nagant_sniper"); 
level.player giveWeapon("tt30"); 
level.player switchToWeapon("mosin_nagant_sniper");

}
*/



////////////////////////**** OBJECTIVES ****////////////////////////



objective_1()
{

objective_add(1, "active", &"STALINGRAD_OBJ_OFFICER", (2504, 1000, 304));
objective_current (1);
a = getent("start_music","targetname");

if(getCvarInt("b2f_music") != 0)
	a playsound( "soviet_tension_fragment01" );

level.officer waittill("death");
wait(1);
objective_state(1, "done");
maps\_utility::levelStartSave();
wait(2);
thread objective_2();

}


objective_2()
{

objective_add(2, "active", &"STALINGRAD_OBJ_DOCUMENTS", (3066, 1904, 300));
objective_current (2);
level.document show();
trig = getent("doc_trig","targetname");
trig waittill("trigger");
trig delete();
level.player playsound("documents");
level.document delete();
wait(1);
objective_state(2, "done");
maps\_utility::levelStartSave();
wait(2);
thread objective_3();
wait(2);
thread door_bust();

}


objective_3()
{

objective_add(3, "active", &"STALINGRAD_OBJ_MEET", (5088, 3152, 160));
objective_current (3);
wait_node = getnode ("wait_node", "targetname");
level.romanenko setgoalnode(getnode("wait_node", "targetname"));
level.romanenko set_forcegoal();
level.romanenko.goalradius = 1;
trig = getent("obj3_trigger","script_noteworthy");
trig waittill("trigger");
objective_state(3, "done");
maps\_utility::levelStartSave();
wait(1);
wait_node thread maps\_anim::anim_single_solo (level.romanenko, "wait");
wait(1);
thread objective_4();
thread patrollers();

}


objective_4()
{

a = getent("protect_music","targetname");

if(getCvarInt("b2f_music") != 0)
	a playsound( "soviet_holdline_soft" );

objective_add(4, "active", &"STALINGRAD_OBJ_PROTECT", (5080, 3712, 296));
objective_current (4);
level waittill ("romanenko_alive");
objective_state(4, "done");
maps\_utility::levelStartSave();

}


objective_5()
{

objective_add(5, "active", &"STALINGRAD_OBJ_SNIPERS", (5940, 7450, 76));
objective_current (5);
EATG = getent("EATG","targetname");

if(getCvarInt("b2f_music") != 0)
	EATG playsound( "EATG" );

level waittill("snipers_dead");
objective_state(5, "done");
maps\_utility::levelStartSave();

}


objective_6()
{

objective_add(6, "active", &"STALINGRAD_OBJ_LAST_SNIPER", (5028, 9536, 291));
objective_current (6);
thread obj6_ender();

}


obj6_ender()
{

snipers = getentarray("last_sniper", "script_noteworthy");
for (i=0; i < snipers.size; i++ )
{
	if(isAlive(snipers[i]))

	snipers[i] waittill("death");

	continue;

		}
level.sniper_trig_last = getent("sniper_triglast","script_noteworthy");
level.sniper_trig_last triggeroff();
objective_state(6, "done");
maps\_utility::levelStartSave();
wait(2);
thread objective_7();

}


objective_7()
{

objective_add(7, "active", &"STALINGRAD_OBJ_TRUCK", (3530, 10341, 0));
objective_current (7);
level waittill ("truck_mounted");
objective_state(7, "done");
maps\_utility::levelStartSave();
wait(2);
thread objective_8();

}


objective_8()
{

objective_add(8, "active", &"STALINGRAD_OBJ_POSITION", (-3808, -226, 138));
objective_current (8);
level waittill ("obj8_done");
objective_state(8, "done");
maps\_utility::levelStartSave();


}


objective_9()
{

objective_add(9, "active", &"STALINGRAD_OBJ_OFFICER1", (-824, 370, 0));
objective_current (9);
thread officer1();
level waittill ("obj9_done");
objective_state(9, "done");
maps\_utility::levelStartSave();
wait(1);
thread objective_10();

}


objective_10()
{

objective_add(10, "active", &"STALINGRAD_OBJ_OFFICER2", (-824, 370, 0));
objective_current (10);
thread officer2();
level waittill ("obj10_done");
objective_state(10, "done");
maps\_utility::levelStartSave();
wait(1);
thread objective_11();

}


objective_11()
{

objective_add(11, "active", &"STALINGRAD_OBJ_OFFICER3", (-824, 370, 0));
objective_current (11);
thread officer3();
level waittill ("obj11_done");
objective_state(11, "done");
maps\_utility::levelStartSave();
thread truck_reinforcements();

}


objective_12()
{

objective_add(12, "active", &"STALINGRAD_OBJ_DEFEND", (-3862, 98, 150));
objective_current (12);
thread tension_build();
level waittill ("obj12_done");
objective_state(12, "done");
maps\_utility::levelStartSave();
wait(2);
thread objective_13();

}


objective_13()
{

iprintlnbold (&"STALINGRAD_REGROUP");
thread attack_sounds();
wait(10);
objective_add(13, "active", &"STALINGRAD_OBJ_ATTACK", (-632, 520, -120));
objective_current (13);
level waittill ("obj13_done");
objective_state(13, "done");
maps\_utility::levelStartSave();
wait(1);
level.player playsound ("takenit");
wait(6);
level.player playsound ("tomorrow");
wait(3);
thread objective_14();

}


objective_14()
{

objective_add(14, "active", &"STALINGRAD_OBJ_PLANES");
objective_current (14);
level.player playsound ("takecover");
wait(4);
thread planes();
level.player playsound ("moveitrun");
wait(2);
thread bombing();
level waittill ("obj14_done");
objective_state(14, "done");
wait(2);
level.player playsound ("numbersdidntcomeup");
wait(4);
thread end();

}




////////////////////////**** EXPLOSIVES SEQUENCE ****////////////////////////



patrollers()
{

level.player.ignoreme = true;
patrollers = getentarray("patrollers", "targetname");
for (i=0; i < patrollers.size; i++ )
patrollers[i] stalingradspawn();
patrollers_train = getentarray("patrollers_train", "script_noteworthy");
for (i=0; i < patrollers_train.size; i++ )
{
	if(isAlive(patrollers_train[i]))

	patrollers_train[i] waittill("death");

	continue;

		}
wait(2);
level.romanenko playsound("got_tnt");
thread planting_sequence();

}


planting_sequence()
{

level.romanenko notify("stop magic bullet shield");
level.romanenko.ignoreme = false;
plant1_node = getnode ("plant1_node", "targetname");
level.romanenko setgoalnode(getnode("plant1_node", "targetname"));
level.romanenko set_forcegoal();
level.romanenko.goalradius = 1;
level.romanenko waittill("goal");
plant1_node  thread anim_single_solo(level.romanenko, "plant");

plant2_node = getnode ("plant2_node", "targetname");
level.romanenko setgoalnode(getnode("plant2_node", "targetname"));
level.romanenko set_forcegoal();
level.romanenko.goalradius = 1;
level.romanenko waittill("goal");
maps\_utility::levelStartSave();
plant2_node  thread anim_single_solo(level.romanenko, "plant");
level notify ("romanenko_planting");

plant3_node = getnode ("plant3_node", "targetname");
level.romanenko setgoalnode(getnode("plant3_node", "targetname"));
level.romanenko set_forcegoal();
level.romanenko.goalradius = 1;
level.romanenko waittill("goal");
plant3_node  thread anim_single_solo(level.romanenko, "plant");

plant4_node = getnode ("plant4_node", "targetname");
level.romanenko setgoalnode(getnode("plant4_node", "targetname"));
level.romanenko set_forcegoal();
level.romanenko.goalradius = 1;
level.romanenko waittill("goal");
plant4_node  thread anim_single_solo(level.romanenko, "plant");

level.romanenko setgoalnode(getnode("boom_node", "targetname"));
level.romanenko set_forcegoal();
level.romanenko.goalradius = 1;
wait(7);
level.romanenko playsound("charges_set");
level.romanenko waittill("goal");
level notify("romanenko_alive");
wait(2);
thread stopwatch();

}


garage_germans()
{

level waittill("garage_open");
germans = getentarray("garage_germans", "targetname");
for (i=0; i < germans.size; i++ )
germans[i] stalingradspawn();

}


stopwatch()
{

level.bombstopwatch = maps\_utility::getstopwatch(60);
bombs_tick = getent("bombs_tick","targetname");
bombs_tick playLoopSound( "bomb_tick" );
level.bombstopwatch setClock(10, 60, "hudStopwatch", 64, 64);
wait(10);
bombs_tick stopLoopSound( "bomb_tick" ); 
level.bombstopwatch destroy();
wait(1);
thread fireworks_sounds();
thread fireworks_fx();
thread train1();
thread train2();
thread train3();
thread train4();
wait(8);
level.romanenko playsound("coughing");

}


train1()
{

train1 = getent("train1", "script_noteworthy");
maps\_fx::OneShotfx("big_explosion_fire", (5600, 3577, 0));
train1 playsound("train1_boom");
earthquake(.4, 1.5, level.player.origin, 1000);
train1 movez (140,0.6,0.5);
train1 rotateroll (-40,0.6,0.6);
wait(0.6);
train1 movez (-110,0.6,0.4);
train1 rotateroll (-40,0.6,0.6);
thread train_damage();

}


train2()
{

train2 = getent("train2", "script_noteworthy");
wait(5);
maps\_fx::OneShotfx("big_explosion_smoke", (5600, 2676, 0));
train2 playsound("train1_boom");
earthquake(.4, 1.5, level.player.origin, 1000);
train2 movez (140,0.6,0.5);
train2 rotateroll (-40,0.6,0.6);
wait(0.6);
train2 movez (-110,0.6,0.4);
train2 rotateroll (-40,0.6,0.6);

}


train3()
{

train3 = getent("train3", "script_noteworthy");
wait(10);
maps\_fx::OneShotfx("big_explosion_smoke", (5984, 3568, 8));
train3 playsound("train1_boom");
earthquake(.4, 1.5, level.player.origin, 1000);
train3 movez (110,0.5,0.5);
train3 rotateroll (45,0.6,0.6);
wait(0.5);
train3 movez (-80,0.6,0.4);
train3 rotateroll (45,0.6,0.6);

}

train4()
{

train4 = getent("train4", "script_noteworthy");
wait(15);
maps\_fx::OneShotfx("big_explosion_fire", (6000, 2640, 8));
train4 playsound("train1_boom");
earthquake(.4, 1.5, level.player.origin, 1000);
train4 movez (140,0.6,0.5);
train4 rotateroll (40,0.6,0.6);
wait(0.6);
train4 movez (-110,0.6,0.4);
train4 rotateroll (40,0.6,0.6);

}


fireworks_sounds()
{

fireworks1 = getent("fireworks1", "script_noteworthy");
fireworks1 playsound("fireworks1");
wait(2);
fireworks2 = getent("fireworks2", "script_noteworthy");
fireworks2 playsound("fireworks2");
wait(5);
fireworks3 = getent("fireworks3", "script_noteworthy");
fireworks3 playsound("fireworks3");
wait(5);
fireworks4 = getent("fireworks4", "script_noteworthy");
fireworks4 playsound("fireworks4");
wait(4);
fireworks1 playsound("fireworks1");
wait(8);
thread objective_5();
wait(2);
maps\_utility::levelStartSave();
thread building_jump_sequence();

}


fireworks_fx()
{

maps\_fx::loopfx("small_explo_sparks", (5528, 3424, 72), 4.5,undefined,undefined,undefined,15);
maps\_fx::loopfx("small_explo", (5520, 2648, 72), 3,undefined,undefined,undefined,18);
maps\_fx::loopfx("small_explo", (5912, 3400, 72), 4,undefined,undefined,undefined,20);
maps\_fx::loopfx("small_explo", (5928, 2792, 72), 6,undefined,undefined,undefined,20);
maps\_fx::loopfx("small_explo", (5632, 3272, 144), 5,undefined,undefined,undefined,17);
maps\_fx::loopfx("small_explo_sparks", (5928, 3160, 136), 4.3,undefined,undefined,undefined,20);
maps\_fx::loopfx("small_explo_sparks", (5848, 2696, 168), 5,undefined,undefined,undefined,20);
maps\_fx::loopfx("small_explo", (5632, 3008, 104), 4.5,undefined,undefined,undefined,19);
maps\_fx::loopfx("small_explo", (5488, 3744, 104), 3.8,undefined,undefined,undefined,20);
maps\_fx::loopfx("small_explo_sparks", (5600, 2672, 184), 5.4,undefined,undefined,undefined,20);
maps\_fx::loopfx("small_explo", (5840, 3320, 184), 5.7,undefined,undefined,undefined,20);
maps\_fx::loopfx("small_explo_sparks", (6200, 3472, 208), 4,undefined,undefined,undefined,21);

}


train_damage()
{

level.dmg_trig triggerOn();

}


ignore()
{

trig = getent("ignore_trigger","targetname");
trig waittill("trigger");
level.player.ignoreme = false;

}


mission_failure()
{

level endon("romanenko_alive");
while (true)
	{

	level.romanenko waittill("death");
	setCvar("ui_deadquote", &"STALINGRAD_FAILED_TO_PROTECT");
	maps\_utility::missionFailedWrapper();

	}

}




////////////////////////**** BUILDING JUMPING SEQUENCE ****////////////////////////



factory_germans()
{

trig = getent("factory_trigger","targetname");
trig waittill("trigger");
germans = getentarray("factory_germans", "targetname");
for (i=0; i < germans.size; i++ )
germans[i] stalingradspawn();

}


hole1_germans()
{

trig = getent("hole1_trigger","targetname");
trig waittill("trigger");
wait(15);
germans = getentarray("hole1_germans", "script_noteworthy");
for (i=0; i < germans.size; i++ )
germans[i] stalingradspawn();
germans[i].accuracy = 100;

}


hole2_germans()
{

trig = getent("hole2_trigger","targetname");
trig waittill("trigger");
wait(15);
germans = getentarray("hole2_germans", "script_noteworthy");
for (i=0; i < germans.size; i++ )
germans[i] stalingradspawn();
germans[i].accuracy = 100;

}


germans_delete()
{

germans = getentarray("hole1_germans","script_noteworthy");	
for(i=0;i<germans.size;i++)
if(isalive(germans[i]))
germans[i] delete();

germans2 = getentarray("hole2_germans","script_noteworthy");	
for(i=0;i<germans2.size;i++)
if(isalive(germans2[i]))
germans2[i] delete();

}


sniper_sound1()
{

sniper_trig1 = getent("sniper_trig1","script_noteworthy");
sniper_sound1 = getent("sniper_sound1","targetname");
sniper_trig1 waittill("trigger");
sniper_sound1 playsound("pavlov_kar98ksniper");
sniper_trig1 delete();

}


sniper_sound2()
{

sniper_trig2 = getent("sniper_trig2","script_noteworthy");
sniper_sound2 = getent("sniper_sound2","targetname");
sniper_trig2 waittill("trigger");
sniper_sound2 playsound("pavlov_kar98ksniper");
sniper_trig2 delete();

}


sniper_sound3()
{

sniper_trig3 = getent("sniper_trig3","script_noteworthy");
sniper_sound3 = getent("sniper_sound3","targetname");
sniper_trig3 waittill("trigger");
sniper_sound3 playsound("pavlov_kar98ksniper");
sniper_trig3 delete();

}


sniper_sound4()
{

sniper_trig4 = getent("sniper_trig4","script_noteworthy");
sniper_sound4 = getent("sniper_sound4","targetname");
sniper_trig4 waittill("trigger");
sniper_sound4 playsound("pavlov_kar98ksniper");
sniper_trig4 delete();

}


sniper_sound5()
{

sniper_triglast = getent("sniper_triglast","script_noteworthy");
sniper_sound5 = getent("sniper_sound5","targetname");
sniper_triglast waittill("trigger");
sniper_sound5 playsound("pavlov_kar98ksniper");


}


building_jump_sequence()
{

snipers_clip = getent("snipers_clip", "targetname");
snipers_clip delete();
level.romanenko playsound("follow_me");
level.romanenko.rank = "allied_officer";
level.romanenko.anim_disablePain = true;
level.romanenko thread magic_bullet_shield();
level.romanenko setgoalnode(getnode("sniper1_node", "targetname"));
level.romanenko set_forcegoal();
level.romanenko.goalradius = 1;
level.romanenko waittill("goal");
wait(2);
level.romanenko playsound("anticipate");

snipers1 = getentarray("snipers1", "script_noteworthy");
for (i=0; i < snipers1.size; i++ )
{
	if(isAlive(snipers1[i]))

	snipers1[i] waittill("death");

	continue;

		}

wait(1);
level.romanenko playsound("youhithim");
maps\_utility::levelStartSave();
level.sniper_trig1 = getent("sniper_trig1","script_noteworthy");
level.sniper_trig1 triggeroff();
wait(2);
level.romanenko setgoalnode(getnode("sniper2_node", "targetname"));
level.romanenko set_forcegoal();
level.romanenko.goalradius = 1;
level.romanenko waittill("goal");

snipers2 = getentarray("snipers2", "script_noteworthy");
for (i=0; i < snipers2.size; i++ )
{
	if(isAlive(snipers2[i]))

	snipers2[i] waittill("death");

	continue;

		}

wait(1);
level.romanenko playsound("goodshotcomrade");
maps\_utility::levelStartSave();
level.sniper_trig2 = getent("sniper_trig2","script_noteworthy");
level.sniper_trig2 triggeroff();
wait(2);
level.romanenko setgoalnode(getnode("encounter_sniper3_node", "targetname"));
level.romanenko set_forcegoal();
level.romanenko.goalradius = 1;
level.romanenko waittill("goal");

snipers3 = getentarray("snipers3", "script_noteworthy");
for (i=0; i < snipers3.size; i++ )
{
	if(isAlive(snipers3[i]))

	snipers3[i] waittill("death");

	continue;

		}

wait(1);
level.romanenko playsound("hesdead");
maps\_utility::levelStartSave();
level.sniper_trig3 = getent("sniper_trig3","script_noteworthy");
level.sniper_trig3 triggeroff();
wait(2);
level.romanenko setgoalnode(getnode("sniper4_node", "targetname"));
level.romanenko set_forcegoal();
level.romanenko.goalradius = 1;
level.romanenko waittill("goal");

snipers4 = getentarray("snipers4", "script_noteworthy");
for (i=0; i < snipers4.size; i++ )
{
	if(isAlive(snipers4[i]))

	snipers4[i] waittill("death");

	continue;

		}

wait(1);
level.romanenko playsound("letsgo");
level notify("snipers_dead");
level.sniper_trig4 = getent("sniper_trig4","script_noteworthy");
level.sniper_trig4 triggeroff();
level.romanenko notify("stop magic bullet shield");
level.romanenko setgoalnode(getnode("romanenko_death_node", "targetname"));
level.romanenko set_forcegoal();
level.romanenko.goalradius = 1;
level.romanenko waittill("death");
thread objective_6();

}




////////////////////////**** TRUCK RIDE SEQUENCE ****////////////////////////


truck_talker_trigger()
{

trigger = getent("truck_talker_trigger","targetname");
trigger waittill("trigger");
level.player playsound("no_time_to_waste");
thread germans_delete();

}


truck_ride()
{

truck = getent("truck_russian","targetname");
aVehicle = maps\_vehicle::scripted_spawn(3);
truck = aVehicle[0];
truck.pos_id = 0;
thread truck_soldiers_setup();
level.player.on_truck = false;
truck thread mount_truck();
trigger = getent("mount_truck","targetname");
trigger waittill("trigger");
if (!level.player.on_truck)
level waittill("player on truck");
truck startEngineSound();
wait(3);
truck.health = 1000;
level thread maps\_vehicle::gopath(truck);
truck waittill("reached_end_node");
level.player unlink();
level.player setorigin(level.player.origin + (0,16,8));
level.player allowLeanLeft(true);
level.player allowLeanRight(true);
level.player allowProne(true);
truck stopEngineSound();
level.clip_square show();

}


mount_truck()
{

trigger = getent("mount_trigger","targetname");
trigger sethintstring(&"STALINGRAD_TRUCK_CLIMB_HINT");
trigger waittill("trigger");
trigger triggerOff();
moverorg = spawn("script_origin",level.player.origin);
moverorg.angles = level.player.angles;
level.player dontInterpolate();
level.player playerlinktoabsolute(moverorg);
mountorigin = self gettagorigin("tag_climbnode")+(0,0,-16);
movetime = (1.0/100.0) * distance(level.player.origin, mountorigin);
println("movetime is ",movetime);
moverorg moveTo(mountorigin, movetime, 0, 0);
moverorg waittill ("movedone");
playerorigin = self getTagOrigin("tag_player");
moverorg moveTo(playerorigin, 1, 0, 0);
moverorg waittill ("movedone");
tagorg = self getTagOrigin("tag_player");
level.player setorigin ((self getTagOrigin ("tag_player")));
level.player unlink();
level.player playerLinkToDelta (self, "tag_player", 0.1);
level.player allowLeanLeft(false);
level.player allowLeanRight(false);
level.player allowProne(false);
moverorg delete();
level notify("player on truck");
level.player.on_truck = true;
level notify ("truck_mounted");
//thread weapon_reset2();	
a = getent("truck_music","targetname");

if(getCvarInt("b2f_music") != 0)
	a playsound( "soviet_charge01" );
}


exploder9()
{

trigger = getent("exploder9","targetname");
trigger waittill("trigger");
earthquake(.4, 1, level.player.origin, 1000);

}


exploder10()
{

trigger = getent("exploder10","targetname");
trigger waittill("trigger");
earthquake(.4, 1, level.player.origin, 1000);

}


exploder11()
{

trigger = getent("exploder11","targetname");
trigger waittill("trigger");
earthquake(.4, 1, level.player.origin, 1000);

}


exploder12()
{

trigger = getent("exploder12","targetname");
trigger waittill("trigger");
earthquake(.4, 1, level.player.origin, 1000);

}


truck_germans()
{

trigger = getent("truck_germans_spawn","targetname");
trigger waittill("trigger");
aVehicle = maps\_vehicle::scripted_spawn(4);
truck_germans = aVehicle[0];
truck_germans.pos_id = 0;
level thread maps\_vehicle::gopath(truck_germans);
wait(5);
level.player playsound("kill_bastards");
wait(10);
level.player playsound("not_get_away");
truck_germans waittill("reached_end_node");
truck_germans dodamage(truck_germans.health+1000,truck_germans.origin);
earthquake(0.6, 2, level.player.origin, 1000);
truck_germans notify ("death");
wait(2);
level.player playsound("eat_that");
wait(3);
level.player playsound("negotiate");

}


truck_crash_sound()
{

truck_crash = getent("truck_crash_sound","targetname");
trig = getent("truck_crash_sound_trig","targetname");
trig waittill("trigger");
truck_crash playsound("truck_crash");
earthquake(.4, 3, level.player.origin, 1000);

}


truck_horn()
{

horn = getent("horn","targetname");
trig = getent("horn_trigger","targetname");
trig waittill("trigger");
horn playsound("truck_horn");

}




////////////////////////**** ZUBOV SEQUENCE ****////////////////////////



lieutenant_talk()
{

level.lieutenant setgoalnode(getnode("lieutenant_node", "script_noteworthy"));
level.lieutenant set_forcegoal();
level.lieutenant.goalradius = 1;
level.victor setgoalnode(getnode("victor_node", "script_noteworthy"));
level.victor set_forcegoal();
level.victor.goalradius = 1;
trig = getent("victor_trig","targetname");
trig waittill("trigger");
lieutenant_node = getnode ("lieutenant_node", "script_noteworthy");
lieutenant_node thread maps\_anim::anim_single_solo (level.lieutenant, "report");
wait(7);
thread victor_talk();

}


victor_talk()
{

level.lieutenant setgoalnode(getnode("lieutenant_node2", "script_noteworthy"));
victor_node = getnode ("victor_node", "script_noteworthy");
victor_node thread maps\_anim::anim_single_solo (level.victor, "follow");
wait(3);
level.victor setgoalnode(getnode("victor_node2", "script_noteworthy"));
thread zubov_talk();

}


zubov_talk()
{

trig = getent("zubov_trig","targetname");
trig waittill("trigger");
level notify ("obj8_done");
zubov_node = getnode ("zubov_node", "script_noteworthy");
zubov_node thread maps\_anim::anim_single_solo (level.zubov, "officers");
wait(17);
thread objective_9();

}


officer1()
{

thread officer1_sounds();
level.player.ignoreme = true;
officer = zzz_spawn_officer("officer1");	// zzz_b2f_weapon_fix: 1.1 fix 1, keep trying until the officer really spawns
if (isalive(officer))
	officer waittill("death");

wait(1);
level.zubov playsound("hesdead1");
level notify ("obj9_done");

}


officer1_sounds()
{

trig1 = getent("officer1_trig1","script_noteworthy");
trig1 waittill("trigger");
level.zubov playsound("redbldgleft");

trig2 = getent("officer1_trig2","script_noteworthy");
trig2 waittill("trigger");
level.zubov playsound("majorismoving");

trig3 = getent("officer1_trig3","script_noteworthy");
trig3 waittill("trigger");
level.zubov playsound("thereyouseehim");

}


officer2()
{

thread officer2_sounds();
officer = zzz_spawn_officer("officer2");	// zzz_b2f_weapon_fix: 1.1 fix 1, keep trying until the officer really spawns
if (isalive(officer))
	officer waittill("death");

wait(1);
level.zubov playsound("hesdead2");
level notify ("obj10_done");

}


officer2_sounds()
{

trig1 = getent("officer2_trig1","script_noteworthy");
trig1 waittill("trigger");
level.zubov playsound("movingaroundagain");

trig2 = getent("officer2_trig2","script_noteworthy");
trig2 waittill("trigger");
level.zubov playsound("seelieutenant");

}


officer3()
{

thread officer3_sounds();
officer = zzz_spawn_officer("officer3");	// zzz_b2f_weapon_fix: 1.1 fix 1, keep trying until the officer really spawns
if (isalive(officer))
	officer waittill("death");

wait(1);
level.zubov playsound("thatsit");
level notify ("obj11_done");

}


officer3_sounds()
{

trig1 = getent("officer3_trig1","script_noteworthy");
trig1 waittill("trigger");
level.zubov playsound("anotherofficer");

}


trigger_hurt_square()
{

trig = getent("player_dumb","script_noteworthy");
trig waittill("trigger");
sound = getent("player_killed","targetname");
sound playsound("pavlov_kar98ksniper");

}



////////////////////////**** COUNTER_ATTACK ****////////////////////////




tension_build()
{

smokegrenade1 = getent("smokenade1", "targetname");
smokegrenade2 = getent("smokenade2", "targetname");
playfx(level.smokegrenade, smokegrenade1.origin);
playfx(level.smokegrenade, smokegrenade2.origin);
wait(2);
level.victor playsound("headsup");
wait(4);
level.victor playsound("waitclose");
wait(3);
OF = getent("OF","targetname");

if (getCvarInt("b2f_music") != 0)
	OF playsound("OF");

wait(22);
thread counter_attackers();
level.victor playsound("heretheycome");
wait(8);
level.zubov playsound("killfascists");
wait(15);
level.lieutenant playsound("comingrightatus");

}


counter_attackers()
{

level.player.ignoreme = false;
spawners = getentarray("counter_attackers", "targetname");
level thread maps\_spawner::spawnerflood_spawn (spawners);
for (i=0; i < spawners.size; i++ )
{
//if(isalive(spawners[i]))
{
spawners[i] stalingradspawn();
}
}
yell = getent("yell","targetname");
yell playsound("yell");
wait(5);
thread attack_dead();
thread line_breached();

}


attack_dead()
{

wait(45);
maps\_utility::levelStartSave();
wait(45);
level.flood_trig triggerOn();
germans = getentarray("counter_attackers", "script_noteworthy");
for (i=0; i < germans.size; i++ )
{
	if(isAlive(germans[i]))

	germans[i] waittill("death");

	continue;

		}

wait(2);
level notify ("obj12_done");
level.lieutenant playsound("runcowardshaha");

}


line_breached()
{

trig = getent("line_breached","script_noteworthy");
trig waittill("trigger");
setCvar("ui_deadquote", &"STALINGRAD_FAILED_TO_DEFEND");
maps\_utility::missionFailedWrapper();

}


truck_reinforcements()
{

aVehicle = maps\_vehicle::scripted_spawn(5);
truck5 = aVehicle[0];
truck5.pos_id = 0;
level thread maps\_vehicle::gopath(truck5);
wait(5);
level.lieutenant playsound("reinforcements");
wait(4);
level.victor playsound("reinforcements2");
truck5 waittill("reached_end_node");
truck5 notify ("unload");
truck5 stopEngineSound();
thread objective_12();

}




////////////////////////**** ATTACK ****////////////////////////


attack_sounds()
{

POTC = getent("potc","targetname");

if (getCvarInt("b2f_music") != 0)
	POTC playsound( "POTC" );

wait(15);
level.lieutenant playsound("nofallingback");
wait(5);
level.lieutenant playsound("kill");
wait(7);
level.player playsound("drivethemback");
wait(3);
charge = getent("charge","targetname");
charge playsound( "charge" );
maps\_utility::levelStartSave();
thread path1();
wait(2);
level.lieutenant playsound("dieyoufacists");
wait(7);
level.lieutenant playsound("diediedie");
wait(15);
level.lieutenant playsound("hurrycomrades");
wait(15);
level.lieutenant playsound("dirty");

}


path1()
{

level.attack = getnodearray("attack_ndoes", "script_noteworthy");
for (i=0; i < level.attack.size; i++ )
thread attack1();
thread defenders();
trig = getent("player_dumb","script_noteworthy");
trig triggeroff();

}


attack1()
{

allies = getaiarray ("allies");
for (i=0;i<allies.size;i++)
allies[i] setgoalnode (level.attack[i]);
allies[i] set_forcegoal();
allies[i].goalradius = 1;
thread path2();

}


path2()
{

level.attack2 = getnodearray("attack_nodes2", "script_noteworthy");
for ( index = 0; index < level.attack2.size; index++ )
thread attack2();

}


attack2()
{

trig = getent("attack2_trig","script_noteworthy");
trig waittill("trigger");
level.lieutenant playsound("keepafterthem");
allies = getaiarray ("allies");
for (i=0;i<allies.size;i++)
allies[i] setgoalnode (level.attack2[i]);
allies[i] set_forcegoal();
allies[i].goalradius = 1;
wait(10);
level.lieutenant playsound("givingup");

}


defenders()
{

spawners = getentarray("defenders", "targetname");
level thread maps\_spawner::spawnerflood_spawn (spawners);
for (i=0; i < spawners.size; i++ )
{
//if(isalive(spawners[i]))
{
spawners[i] stalingradspawn();
}
}
thread defenders_dead();
}


defenders_dead()
{

trig1 = getent("defenders_die","script_noteworthy");
trig1 waittill("trigger");
germans = getentarray("defenders", "script_noteworthy");
for (i=0; i < germans.size; i++ )
{
	if(isAlive(germans[i]))

	germans[i] waittill("death");

	continue;

		}

wait(2);
level notify ("obj13_done");

}


planes()
{
	
bomberPaths = getVehicleNodeArray( "bomber_path", "targetname" );
bomberPaths = array_randomize( bomberPaths );
	
for ( index = 0; index < bomberPaths.size; index++ )
	{
	bomber = spawnVehicle( "xmodel/vehicle_condor", "plane", "Condor", bomberPaths[index].origin, (0,0,0) );
	if (randomint(2) == 0)	// zzz_b2f_weapon_fix: 1.1 fix 5, random mix of He111 and Condor
		bomber setmodel ("xmodel/vehicle_he111_flying");
	bomber thread Bomber_TrackPath();
	bomber thread Bomber_PlayFlyBy();
	bomber attachPath( bomberPaths[index] );
	bomber startPath();
	duration = randomFloatRange( 2, 5 );
	wait ( duration );
	}
	
}


Bomber_TrackPath()
{
	
self waittill ( "reached_end_node" );
self delete();

}


Bomber_PlayFlyBy()
{
	self endon ( "death" );
	
	while ( 1 )
	{
		if ( self.origin[0] < (level.player.origin[0] + 5000) )
		{
			self playSound( "bomber_fly_by" );
			while ( 1 )
			{
				if ( self.origin[0] < level.player.origin[0] + 512 )
				{
					earthquake( 0.1, .5, level.player.origin, 1000 );
					level.player playRumble( "damage_heavy" );
					return;
				}
				wait ( 0.25 );
			}
		}
		
		wait ( 0.25 );
	}
}


bombing()
{

wait(3);
thread maps\_mortar::generic_style("mortar", 1, undefined, undefined, 5, 5000, undefined);
level notify ("start_mortars");
wait(2);
earthquake(.4, 30, level.player.origin, 1000);
thread maps\_mortar::generic_style("mortar2", 1, undefined, undefined, 5, 5000, undefined);
level notify ("start_mortars2");
thread maps\_mortar::generic_style("mortar3", 1, undefined, undefined, 5, 5000, undefined);
level notify ("start_mortars3");
wait(20);
level notify ("stop_mortars");
level notify ("stop_mortars2");
level notify ("stop_mortars3");
wait(3);
level notify ("obj14_done");

}


end()
{
EATG = getent("EATG","targetname");

if(getCvarInt("b2f_music") != 0)
	EATG playsound( "EATG" );

wait(4);
maps\_endmission::nextmission();
//setsavedcvar("ui_nextmission","3");
//missionSuccess("training", false);
}


////////////////////////**** SEWERS ****////////////////////////



sewer_dust()
{

trig1 = getent("dust1","targetname");
trig1 waittill("trigger");
earthquake(.15, 3, level.player.origin, 850);
level.player playsound("dust1");

trig2 = getent("dust2","targetname");
trig2 waittill("trigger");
earthquake(.15, 3, level.player.origin, 850);
level.player playsound("dust2");

trig3 = getent("dust3","targetname");
trig3 waittill("trigger");
earthquake(.15, 3, level.player.origin, 850);
level.player playsound("dust3");

trig5 = getent("dust5","targetname");
trig5 waittill("trigger");
earthquake(.15, 3, level.player.origin, 850);
level.player playsound("dust4");

trig6 = getent("dust6","targetname");
trig6 waittill("trigger");
earthquake(.15, 3, level.player.origin, 850);
level.player playsound("dust1");

trig7 = getent("dust7","targetname");
trig7 waittill("trigger");
earthquake(.15, 3, level.player.origin, 850);
level.player playsound("dust2");

trig8 = getent("dust8","targetname");
trig8 waittill("trigger");
earthquake(.15, 3, level.player.origin, 850);
level.player playsound("dust3");

}


sewer_talk1()
{

trig1 = getent("sewer_talk_trigger1","targetname");
trig1 waittill("trigger");
origin1 = getent("sewer_talk_origin1","targetname");
origin1 playsound("sewer_talk1");
wait(4);
origin1 playsound("sewer_talk2");
wait(5);
origin1 playsound("sewer_talk3");

}


sewer_talk2()
{

trig2 = getent("sewer_talk_trigger2","targetname");
trig2 waittill("trigger");
origin2 = getent("sewer_talk_origin2","targetname");
origin2 playsound("sewer_talk4");
wait(4);
origin2 playsound("sewer_talk5");
wait(3);
origin2 playsound("sewer_talk6");
wait(4);
origin2 playsound("sewer_talk7");

}


sewer_grid()
{

sewer_grid = getent("sewer_grid","targetname");
trig = getent("sewer_grid_trigger","targetname");
trig waittill("trigger");
sewer_grid rotateto ((160,0,0),1.2);
level.player playsound("sewer_grid");
sewer_grid waittill ("rotatedone");
trig delete();
thread truck1();

}




////////////////////////**** DOORS ****////////////////////////



door1()
{

door1 = getent("door1","targetname");
trig = getent("door1_trigger","targetname");
trig waittill("trigger");
door1 rotateto ((0,90,0),1);
door1 playsound("door1");
door1 waittill ("rotatedone");
trig delete();

}


door_bust()
{

door = getent("door_bust","targetname");
door playsound("door_bust_germans");
wait(11.5);
thread door_busters();
door rotateto ((0,0,90),.4);
door movey (-16,.4);
door playsound("wood_door_kick");
door waittill ("rotatedone");

}


door_busters()
{

door_busters = getentarray("door_busters", "script_noteworthy");
for (i=0; i < door_busters.size; i++ )
door_busters[i] stalingradspawn();
door_busters[i] setgoalentity (level.player);
door_busters[i].goalradius = 1;

}


garage()
{

level waittill ("romanenko_planting");
garage = getent("garage","targetname");
garage_sound = getent("garage_sound","targetname");
garage movez (96,5,2,3);
garage playsound("garage");
garage waittill ("movedone");
level notify("garage_open");

}


door2()
{

door2 = getent("door_exit_factory","targetname");
trig = getent("door_exit_factory_trigger","targetname");
trig waittill("trigger");
door2 rotateto ((0,90,0),1);
door2 playsound("door2");
door2 waittill ("rotatedone");
trig delete();

}




////////////////////////**** VEHICLES ****////////////////////////



truck1()
{

aVehicle = maps\_vehicle::scripted_spawn(1);
truck1 = aVehicle[0];
truck1.pos_id = 0;
level thread maps\_vehicle::gopath(truck1);
truck1 waittill("reached_end_node");
truck1 delete();

}


truck2()
{

trig1 = getent("truck2_trigger","targetname");
trig1 waittill("trigger");
aVehicle = maps\_vehicle::scripted_spawn(2);
truck2 = aVehicle[0];
truck2.pos_id = 0;
level thread maps\_vehicle::gopath(truck2);
truck2 waittill("reached_end_node");
truck2 notify ("unload");
truck2 stopEngineSound();

trig2 = getent("truck2_delete","targetname");
trig2 waittill("trigger");
truck2 delete();
germans = getentarray("truck2_germans","script_noteworthy");	
for(i=0;i<germans.size;i++)
if(isalive(germans[i]))
germans[i] delete();

}


// zzz_b2f_weapon_fix: 1.1 fix 1. The officers were spawned with a single try, which fails when the level already
// has as many soldiers as the game allows. Keep trying, and make room after 2 seconds if needed.
zzz_spawn_officer(name)
{
	spawner = getent(name, "script_noteworthy");
	tries = 0;
	while (1)
	{
		spawner.count = 1;
		officer = spawner stalingradspawn();
		if (!maps\_utility::spawn_failed(officer))
			return officer;
		tries++;
		if (tries >= 8)
		{
			zzz_make_room();
			tries = 0;
		}
		wait (0.25);
	}
}

// Removes the German furthest from the player, only if the player is far away and can't see him
zzz_make_room()
{
	best = undefined;
	bestdist = 1500;
	ai = getaiarray("axis");
	for (i = 0; i < ai.size; i++)
	{
		if (isdefined(ai[i].magic_bullet_shield))
			continue;
		dist = distance(level.player.origin, ai[i].origin);
		if (dist < bestdist)
			continue;
		if (bullettracepassed(level.player geteye(), ai[i].origin + (0, 0, 48), false, ai[i]))
			continue;
		best = ai[i];
		bestdist = dist;
	}
	if (isdefined(best))
		best delete();
}
