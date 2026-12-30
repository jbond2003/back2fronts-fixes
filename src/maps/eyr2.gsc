//entityalias putOnFriendlyChain(); --- but apparently no takeoffFriendlyChain
//chain name in brackets or none
//entityalias setgoalentity(level.player); --- should work aswell
// doom thread in utility
//	self teleport((0,0,-15000));
//	self dodamage(self.health + 1, (0,0,0));
#include maps\_utility;
#include maps\_anim;
#using_animtree("generic_human");

main()
{

	//*** Campaign
	level.campaign = "british";

	maps\_tiger::main("xmodel/vehicle_tiger_woodland");
	maps\_load::main();
	maps\eastyorks2_fx::main();
	maps\eyr2_anim::main();
	level thread maps\eyr2_amb::main();

	precacheShader("hudStopwatch");
	precacheShader("hudStopwatchNeedle");

	precacheshader("black");
	precacheString(&"EASTYORKS_INTRO_1");
	precacheString(&"EASTYORKS_INTRO_2");
	precacheString(&"EASTYORKS_INTRO_3");
	precacheString(&"EASTYORKS_INTRO_4");


setExpFog(0.0002, 0.686, 0.611, 0.486, 0);

//	setCullFog(0, 9000, 0.686, 0.611, 0.486, 0);

//thread setupplayer();
thread setup_chain();
thread setup_price();
thread setup_jock();
thread startup();
thread field1();
thread fieldaction();
thread obj2sorted();
thread cleanup1();
thread support();
thread specialmg();
thread outofway();
thread chain4swap5();
thread bigcleanup1();
thread savegame3();
thread smackdoor();
thread outofway2();
thread backtochain2();
thread barrelsafe1();
thread barrelsafe2();
thread thebigbang();
thread upperrid();
thread officermg42();
thread cleanuphq1();
thread savegame6();
thread savegame7();
thread reduce1();
thread outofway3();
thread backtochain3();
thread teleportation();
thread tunnels();
thread cleanchain();
thread numbersup();
thread hitdoor();
thread mr_rpg();
thread switchto10();
thread outofway4();
thread headquarters();
thread bad_rendezvous();
thread teleportation2();
thread rendezvous2();
thread the_plan();
thread tankhere();
thread tankbomb();
thread pastfield();
thread priceshutit();
thread intotunnel();
thread insidemain1();
thread ambushedup();
thread keepbloodystill();
thread grayson();
thread secondtunnel();
thread mgs();
thread flanksound();
thread bunker1fx1();
thread bunker1fx2();
thread roundback1fx2();
thread roundback1fx3();
thread maintunnelfx1();
thread maintunnelfx2();
thread maintunnelfx3();
thread maintunnelfx4();
thread maintunnelfx5();
thread maintunnelfx6();
thread maintunnelfx7();
thread watchmines1();
thread watchmines2();
thread watchmines3();
thread watchmines4();
thread watchmines5();
thread finaleroof();
thread watchmines6();
thread watchmines7();
thread churchgates();
thread gatethruhint();
thread gatethruhint1();
thread playerinchurch();
thread part2();
thread tun2d1();
thread tun2d2();
thread tun2d3();
thread getchurch();
thread rallypointhint();
thread moveuphint();
thread tochurchmove();
thread startchurch();
thread finalekickoff();
thread backoftank();
thread churchmenhere();
thread backoftank2();
thread finalefxloop();
thread southerndoor();

maps\_introscreen::introscreen_delay(&"EASTYORKS_INTRO_1", &"EASTYORKS_INTRO_2", &"EASTYORKS_INTRO_3", &"EASTYORKS_INTRO_4");

}

/*
setupplayer()
{
		level.player takeallweapons();

		level.player giveWeapon("enfield");
		level.player giveWeapon("hp1935");
		level.player giveWeapon("mk1britishfrag");
		level.player giveWeapon("smoke_grenade_british");

		level.player switchToWeapon("enfield");
		level.player switchToOffhand("mk1britishfrag");

		level.player setViewmodel("xmodel/viewmodel_hands_british");
}
*/

setup_chain()
{
	start1trig = getent("chainstart", "targetname");
	start1trig waittill("trigger");

		level.maxfriendlies = 0;

chain_off("2");
chain_off("3");
chain_off("4");
chain_off("5");
chain_off("6");
chain_off("7");
chain_off("8");
chain_off("9");
chain_off("10");
chain_off("11");
chain_off("12");
chain_off("13");
chain_off("14");
chain_off("15");

axis1trig = getent("axis1go", "script_noteworthy");
axis1trig triggeroff();

save3trig = getent("save3", "targetname");
save3trig triggeroff();

charge1offtrig = getent("charge1end", "targetname");
charge1offtrig triggeroff();

rendezvous1 = getent("regroup1", "targetname");
rendezvous1 triggeroff();

stop16trig = getent("stopspawn16", "targetname");
stop16trig triggeroff();

rally1trig = getent("rally1", "targetname");
rally1trig triggeroff();

chgatehinttrig = getent("gatehint", "targetname");
chgatehinttrig triggeroff();

churchstarttrig = getent("churchclear", "targetname");
churchstarttrig triggeroff();

facupfinaltrig = getent("facupfinal", "targetname");
facupfinaltrig triggeroff();

lastfxtrig = getent("lastfx", "targetname");
lastfxtrig triggeroff();

east1trig = getent("east1go", "script_noteworthy");
east1trig triggeroff();

north1trig = getent("north1go", "script_noteworthy");
north1trig triggeroff();

stop23trig = getent("stop23", "targetname");
stop23trig triggeroff();

stop24trig = getent("stop24", "targetname");
stop24trig triggeroff();

stop25trig = getent("stop25", "targetname");
stop25trig triggeroff();

door1 = getent("door1", "targetname");
door1 rotateto((0, 90, 0), 1);

door6 = getent("door6", "targetname");
door6 rotateto((-110, 0, 0), 1);

churchdoor1 = getent("chdoor1", "targetname");
churchdoor1 rotateto((0, -90, 0), 1);

myspit1 = getent("spit1", "targetname");
myspit1 hide();

myspit2 = getent("spit2", "targetname");
myspit2 hide();

myspit3 = getent("spit3", "targetname");
myspit3 hide();

myspit4 = getent("spit4", "targetname");
myspit4 hide();

myspit5 = getent("spit5", "targetname");
myspit5 hide();

myspit6 = getent("spit6", "targetname");
myspit6 hide();

myspit7 = getent("spit7", "targetname");
myspit7 hide();

myspit8 = getent("spit8", "targetname");
myspit8 hide();

thebomb1 = getent("bomb1", "targetname");
thebomb1 hide();

thebomb2 = getent("bomb2", "targetname");
thebomb2 hide();

newwindow = getent("churchhole2a", "targetname");
newwindow hide();

otherwin2 = getent("otherwindow2", "targetname");
otherwin2 hide();

	//turn BC off so I can have characters speak
	battlechatterOff ("allies");

}

setup_price()
{

	level.price = getent("price","script_noteworthy");
	level.price setBattleChatter(false);
	level.price.rank = "allied_officer";
	level.price.anim_disablePain = true;
	level.price thread magic_bullet_shield();
	level.price.animname = "price";

}

setup_jock()
{
	level.macgregor = getent("macgregor","script_noteworthy");
	level.macgregor setBattleChatter(false);
	level.macgregor.rank = "allied_officer";
	level.macgregor.anim_disablePain = true;
	level.macgregor thread magic_bullet_shield();
	level.macgregor.animname = "macgregor";

wait(1);

	level.macgregor setgoalentity(level.player);

}

startup()
{

psstart = getnode("unlucky1", "targetname");
poorsod = getent("unlucky", "targetname");
poorsod thread magic_bullet_shield();
poorsod setgoalnode(psstart);

wait(1);

level.macgregor playsound("eldaba_mac_davissergeant");

wait(2.7);

level.macgregor playsound("toujane_bs2_luckybastard");

wait(1.7);

level.macgregor playsound("eldaba_bs3_cryingshame");

wait(1.7);

level.macgregor playsound("eldaba_mac_hesoneofthem");

wait(2);

level.macgregor playsound("eldaba_mac_bloodytragedy");

wait(1.7);

//level.price playsound("matmata_pri_shutbloodyhole");
level.price anim_single_solo(level.price, "matmata_pri_shutbloodyhole");

wait(2);

level.macgregor playsound("matmata_mcg_mypleasure");

wait(1.5);

level.price anim_single_solo(level.price, "matmata_pri_timetoleave");
//level.price playsound("matmata_pri_timetoleave");

wait(0.1);

level.player freezeControls(false);
//level.price playsound("matmata_pri_timetoleave");

wait(0.1);

//level.player freezeControls(false);

	level.price setgoalentity(level.player);

//		level.player switchToWeapon ("enfield");
//		level.player switchToOffhand("mk1britishfrag");

	objective_add(1, "active", &"EASTYORKS_OBJ1", (103, 2522, -10));
	objective_current(1);


}

field1()
{

field1trig = getent("intofield", "targetname");
field1trig waittill("trigger");

level.price.ignoreme = true;
level.price.pacifist = true;
pricenode1 = getnode("auto33", "targetname");
level.price setgoalnode(pricenode1);

level.macgregor.ignoreme = true;
level.macgregor.pacifist = true;
macgregornode1 = getnode("auto35", "targetname");
level.macgregor setgoalnode(macgregornode1);

man1node1 = getnode("auto32", "targetname");
man2node1 = getnode("auto34", "targetname");
man3node1 = getnode("auto36", "targetname");
man4node1 = getnode("auto37", "targetname");
man5node1 = getnode("auto38", "targetname");
kickoffnode = getnode("kickoff", "targetname");

man1 = getent("brit1", "targetname");
man1 setgoalnode(man1node1);

man2 = getent("brit2", "targetname");
man2 setgoalnode(man2node1);

man3 = getent("brit3", "targetname");
man3 setgoalnode(man3node1);

man4 = getent("brit4", "targetname");
man4 setgoalnode(man4node1);

man5 = getent("brit5", "targetname");
man5 setgoalnode(man5node1);

autosave(1);

wait(1);

chain_off("1");

chain_on("2");

wait(2);

poorsod = getent("unlucky", "targetname");
poorsod setgoalnode(kickoffnode);

level.macgregor playsound("matmata_bs2_badfeeling");
// no anim cos technically it ain't him talking

}

fieldaction()
{


fieldactrig = getent("fieldbang", "targetname");
fieldactrig waittill("trigger");

poorsod = getent("unlucky", "targetname");
poorsod notify ("stop magic bullet shield");

	fieldblast = getent("unluckybang", "targetname");
fieldblast playsound("yorks_incoming");
//wait(0.5);
wait(1);
//explosion 

//	fieldblast = getent("unluckybang", "targetname");
	playfx (level._effect["eldaba_tower_explosion"], fieldblast.origin + (0, 0, 0));
	radiusdamage(fieldblast.origin +(0, 0, 0), 200, 200, 200);
	fieldblast playsound("artillery_explosion");

	earthquake(0.4, 3, level.player.origin, 1024);

level.player playsound("toujane_bs3_gordonbennettwhat");

wait(1);

	playfx (level._effect["drifting"], fieldblast.origin + (0, 0, 0));

	objective_add(2, "active", &"EASTYORKS_OBJ2", (-2984, -440 ,0));
	objective_current(2);

wait(2);

//level.price playsound("alamein_prc_machinegun");
level.price anim_single_solo(level.price, "alamein_prc_machinegun");

wait(3);

//level.macgregor playsound("eldaba_mac_bloodyunderstatement");
level.macgregor anim_single_solo(level.macgregor, "eldaba_mac_bloodyunderstatement");

wait(1);

smoker1 = getent("fieldsmoke", "targetname");
smoker1 playsound("shell_incoming");

wait(2);

	playfx (level._effect["spitfire_bomb_dirt"], smoker1.origin + (0, 0, 0));
	smoker1 playsound("artillery_explosion");

	earthquake(0.3, 2, level.player.origin, 1024);

wait(2);

//level.macgregor playsound("eldaba_mac_flankright");
level.macgregor anim_single_solo(level.macgregor, "eldaba_mac_flankright");

wait(8);

//level.price playsound("alamein_prc_knockoutmg");
level.price anim_single_solo(level.price, "alamein_prc_knockoutmg");

wait(32);


	playfx (level._effect["drifting"], fieldblast.origin + (0, 0, 0));

}

obj2sorted()
{

obj2trig = getent("ob2done", "targetname");
obj2trig waittill("trigger");

move1a = getnode("move1a", "targetname");
move1b = getnode("move1b", "targetname");

level.price setgoalnode(move1a);

level.macgregor setgoalnode(move1b);


	dead1 = getentarray("mgmen1","script_noteworthy");
	for(i=0;i<dead1.size;i++)
	{
  	if(isalive(dead1[i]))
		{
			dead1[i] waittill("death");
		}
	}

	wait(1);
	objective_state(2, "done");

	wait(1);
	objective_current(1);


fuego1 = getent("carfire1", "targetname");
fuego1 playloopsound("bigfire");

chain_off("2");
chain_on("3");

axis1trig = getent("axis1go", "script_noteworthy");
axis1trig triggeron();

	level.maxfriendlies = 5;

door1 = getent("door1", "targetname");
door1 rotateto((0, 0, 0), 1);
//door1 connectpaths();

save3trig = getent("save3", "targetname");
save3trig triggeron();

level.macgregor setgoalentity(level.player);
level.macgregor.ignoreme = false;
level.macgregor.pacifist = false;

level.price teleport(move1a.origin);

wait(1);

level.price setgoalnode(move1a);

wait(1);

level.price waittill("goal");

level.price thread maps\_anim::anim_loop_solo (level.price, "briefing_loop", undefined, "stop_now");

autosave(2);
 
}

cleanup1()
{

clean1trig = getent("starterclean", "targetname");
clean1trig waittill("trigger");

	deadmen1 = getentarray("starters","script_noteworthy");
	for(i=0;i<deadmen1.size;i++)
	{
 	       if(isalive(deadmen1[i]))
		{
			deadmen1[i] dodamage(deadmen1[i].health + 1, (0,0,0));
		}
	}

}

support()
{

support1trig = getent("newguyshere", "targetname");
support1trig waittill("trigger");

wait(2);

	level.maxfriendlies = 3;
}

specialmg()
{

specmg1trig = getent("specmg1go", "targetname");
specmg1trig waittill("trigger");

wait(1);

mgblast1 = getent("gundoor1bang", "targetname");
mgdoor1 = getent("gundoor1", "targetname");

//explosion from mgblast1

playfx (level._effect["exp_pack_doorbreach"], mgblast1.origin + (0, 0, 0));
//	thread maps\_utility::playSoundinSpace("explo_metal_rand", mgblast1.origin);
mgblast1 playsound("explo_metal_rand");

//radiusDamage (mgblast1.origin +(0, 0, 0), 100, 100, 10);
earthquake(0.3, 3, level.player.origin, 1024);

wait(0.3);

mgdoor1 movez(-15000, 0.5);
mgdoor1 connectpaths();
//mgdoor1 delete();

playfx (level._effect["credits_smoke_shield"], mgblast1.origin + (0, 64, 1));

wait(2);

//level.price playsound("alamein_prc_knockoutmg");
level.price anim_single_solo(level.price, "alamein_prc_knockoutmg");

wait(2);

mgdoorman = getentarray("specman1", "script_noteworthy");
	for(i=0;i<mgdoorman.size;i++)
	{
 	       if(isalive(mgdoorman[i]))
		{
			mgdoorman[i] waittill("death");
		}
	}

level.price setgoalentity(level.player);
level.price.ignoreme = false;
level.price.pacifist = false;

level.macgregor setgoalentity(level.player);
level.macgregor.ignoreme = false;
level.macgregor.pacifist = false;

wait(2);

//level.price playsound("alamein_prc_clearbuildings");
level.price anim_single_solo(level.price, "alamein_prc_clearbuildings");

chain_off("3");
chain_on("4");

wait(2);

	level.price setBattleChatter(true);

}

outofway()
{

//get characters out of specmg1's way.

specmove1trig = getent("specmove1", "targetname");
specmove1trig waittill("trigger");

level.price.ignoreme = true;
level.price.pacifist = true;
pricenode2 = getnode("pricehere2", "targetname");
level.price setgoalnode(pricenode2);

level.macgregor.ignoreme = true;
level.macgregor.pacifist = true;
macgregornode2 = getnode("macgregorhere2", "targetname");
level.macgregor setgoalnode(macgregornode2);

}

chain4swap5()
{

chainswap1trig = getent("chain4to5", "targetname");
chainswap1trig waittill("trigger");

chain_off("4");
chain_on("5");

}

bigcleanup1()
{

delete1trig = getent("bigclean1", "targetname");
delete1trig waittill("trigger");

	axisai = getaiarray ("axis");
		for (i=0;i<axisai.size;i++)
		{
			if(isalive(axisai[i]))
			{
//				axisai[i] dodamage(axisai[i].health + 1, (0,0,0));
				axisai[i] doom();
								
			}
		}

	level.maxfriendlies = 4;

rndback1fx1 = getent("rback1fx1", "targetname");

playfx (level._effect["tunnel_dust_duhoc"], (rndback1fx1.origin));
rndback1fx1 playsound("distant_explosion_triggered");

earthquake(0.2, 2, rndback1fx1.origin, 1024);

//setblur (5, 1.0);

wait(2);

//setblur (0, 1.0);

wait(1);

autosave(4);

}

savegame3()
{

save3trig = getent("save3", "targetname");
save3trig waittill("trigger");

	level.price setBattleChatter(false);

//level.price playsound("breakout_pri_excellentdavis");
level.price anim_single_solo(level.price, "breakout_pri_excellentdavis");

level.price setgoalentity(level.player);
level.price.ignoreme = false;
level.price.pacifist = false;

wait(2);

level.price notify("stop_now");

	level.price setBattleChatter(true);

autosave(3);

}

smackdoor()
{

//player hits door with melee attack to open it

smack1trig = getent("smack1", "targetname");
smack1trig waittill("trigger");

level.player playsound("wood_door_kick");

door2 = getent("door2", "targetname");
door2 rotateto((0, 90, 0), 0.5);
door2 connectpaths();

chain_off("5");
chain_on("6");

}

outofway2()
{

//get characters out of specmgs' way.

specmove2trig = getent("specmove2", "targetname");
specmove2trig waittill("trigger");

level.price.ignoreme = true;
level.price.pacifist = true;
pricenode3 = getnode("pricehere3", "targetname");
level.price setgoalnode(pricenode3);

level.macgregor.ignoreme = true;
level.macgregor.pacifist = true;
macgregornode3 = getnode("macgregorhere3", "targetname");
level.macgregor setgoalnode(macgregornode3);

}

backtochain2()
{

moveback2trig = getent("moveback2", "targetname");
moveback2trig waittill("trigger");

level.price.ignoreme = false;
level.price.pacifist = false;
level.price setgoalentity(level.player);

level.macgregor.ignoreme = false;
level.macgregor.pacifist = false;
level.macgregor setgoalentity(level.player);
}

barrelsafe1()
{

barrel1trig = getent("barrel1go", "targetname");
barrel1trig waittill("trigger");

//then remove the clip to allow them to activate

	barrelshield1 = getentarray ("shield1", "targetname");
		for (i=0;i<barrelshield1.size;i++)
		{
			if(isdefined(barrelshield1[i]))
			{
//				barrelshield1[i] movez(-256, 1);
				barrelshield1[i] delete();
			}
		}

fuego2 = getent("chairfire1", "targetname");
fuego2 playloopsound("medfire");

}

barrelsafe2()
{

barrel2trig = getent("barrel2go", "targetname");
barrel2trig waittill("trigger");

//then remove the clip to allow them to activate

	barrelshield2 = getentarray ("shield2", "targetname");
		for (i=0;i<barrelshield2.size;i++)
		{
			if(isdefined(barrelshield2[i]))
			{
//				barrelshield2[i] movez(-256, 1);
				barrelshield2[i] delete();
			}
		}

}

thebigbang()
{

bigdebristrig = getent("bigdebrisgo", "targetname");
bigdebristrig waittill("trigger");

bigdebrisorg = getent("bigdebrisbang", "targetname");

myspit1 = getent("spit1", "targetname");
myspit1end = getent("spit1end", "targetname");
myspit1noise = getent("spit1sound", "targetname");

myspit1 show();

myspit1noise linkto(myspit1);
myspit1noise playLoopSound( "p51_mustang_loop" );

myspit1 moveto(myspit1end.origin, 5);

wait(1.2);

bigdebrisorg playsound("yorks_flyby");

wait(0.9);

playfx (level._effect["tank_explosion_libya"], bigdebrisorg.origin + (0, 0, 0));
bigdebrisorg playsound("building_explosion1");

radiusDamage (bigdebrisorg.origin +(0, 0, 0), 300, 300, 10);
earthquake(0.4, 3, level.player.origin, 1024);

wait(0.3);

		playfx (level._effect["large_dirthit_duhoc"], (-40, 2456, 0));

wait(0.3);

		playfx (level._effect["large_dirthit_duhoc"], (-104, 2232, 8));

wait(0.3);

		playfx (level._effect["large_dirthit_duhoc"], (-248, 2248, 0));

wait(0.3);

		playfx (level._effect["large_dirthit_duhoc"], (-272, 2336, 0));

wait(0.3);

		playfx (level._effect["large_dirthit_duhoc"], (-344, 2472, 0));

wait(0.3);

		playfx (level._effect["large_dirthit_duhoc"], (-368 ,2376, 0));

wait(0.3);

		playfx (level._effect["large_dirthit_duhoc"], (-424, 2240, 16));



playfx (level._effect["credits_smoke_shield"], bigdebrisorg.origin + (-100, 0, 0));


		playfx (level._effect["large_dirthit_duhoc"], (-432, 2536, 16));

wait(0.3);

		playfx (level._effect["large_dirthit_duhoc"], (-544, 2168, 32));


wait(0.3);

		playfx (level._effect["large_dirthit_duhoc"], (-528, 2344, 16));

myspit1noise unlink();
myspit1 hide();
myspit1noise stopLoopSound( "p51_mustang_loop" );

	level.price setBattleChatter(false);
	level.macgregor setBattleChatter(false);

playfx (level._effect["demolition_dust_base"], bigdebrisorg.origin + (400, 0, 0));

wait(5);

playfx (level._effect["demolition_dust_base"], bigdebrisorg.origin + (200, 0, 0));

	charge = getentarray("charge1","targetname");
	level thread maps\_spawner::spawnerflood_spawn(charge);
	for(i=0;i<charge.size;i++)
	{
  	if(isdefined(charge[i]))
		{
//			charge[i] dospawn();
			charge[i] stalingradspawn();
		}
	}

level.price playsound("toujane_bs2_counterattack");

wait(3);

	bigdeb2 = getent("bigdebris2", "targetname");
	bigdeb2 movez(-15000, 0.5);
//	bigdeb2 delete();


	bigdeb3 = getent("bigdebris3", "targetname");
	bigdeb3 movez(-15000, 0.5);
//	bigdeb3 delete();


	bigdeb4 = getent("bigdebris4", "targetname");
	bigdeb4 movez(-15000, 0.5);
//	bigdeb4 delete();


	bigdeb5 = getent("bigdebris5", "targetname");
	bigdeb5 movez(-15000, 0.5);
//	bigdeb5 delete();


wait(1);


level.price playsound("newvillers_bs1_heretheycome");

	bigdeb2 connectpaths();
	bigdeb3 connectpaths();
	bigdeb4 connectpaths();
	bigdeb5 connectpaths();

wait(4);

level.macgregor playsound("eldaba_smoke");

playfx (level._effect["demolition_dust_base_after"], bigdebrisorg.origin + (0, 0, 0));

wait(7);

level.macgregor playsound("eldaba_smoke");

playfx (level._effect["demolition_dust_base_after"], bigdebrisorg.origin + (0, 0, 0));

wait(3);

charge1offtrig = getent("charge1end", "targetname");
charge1offtrig triggeron();

}

upperrid()
{

upridtrig = getent("upperdelete", "targetname");
upridtrig waittill("trigger");

mainroadfx1org = getent("mainroadfx1", "targetname");

playfx (level._effect["sandbag_explosion"], mainroadfx1org.origin + (0, 0, 0));
mainroadfx1org playsound("grenade_explode_mud");

//setblur (8, 1.0);

earthquake(0.2, 2, level.player.origin, 1024);

//make sure the guys locked in buildings around the backway are dead

cleanback1 = getentarray ("roundback", "script_noteworthy");
		for (i=0;i<cleanback1.size;i++)
		{
			if(isalive(cleanback1[i]))
			{
//				cleanback1[i] dodamage(cleanback1[i].health + 1, (0,0,0));
				cleanback1[i] doom();
								
			}
		}

	level.maxfriendlies = 5;

wait(1);

//setblur (0, 3.0);

wait(1);

autosave(5);

}

officermg42()
{

move3trig = getent("specmove3", "targetname");
move3trig waittill("trigger");

level.price.ignoreme = true;
level.price.pacifist = true;
pricenode4 = getnode("pricehere4", "targetname");
level.price setgoalnode(pricenode4);

level.macgregor.ignoreme = true;
level.macgregor.pacifist = true;
macgregornode4 = getnode("macgregorhere4", "targetname");
level.macgregor setgoalnode(macgregornode4);

wait(1);

	objective_state(1, "done");

//wait(1);

	objective_add(3, "active", &"EASTYORKS_OBJ3", (-64, 1760, 16));
	objective_current(3);

wait(1);

//level.price playsound("alamein_prc_knockoutmg");
level.price anim_single_solo(level.price, "alamein_prc_knockoutmg");

mgdoorman2 = getentarray("specman2", "script_noteworthy");
	for(i=0;i<mgdoorman2.size;i++)
	{
 	       if(isalive(mgdoorman2[i]))
		{
			mgdoorman2[i] waittill("death");
		}
	}

level.price setgoalentity(level.player);
level.price.ignoreme = false;
level.price.pacifist = false;

level.macgregor setgoalentity(level.player);
level.macgregor.ignoreme = false;
level.macgregor.pacifist = false;

wait(1);

chain_off("6");
chain_on("7");

//level.price playsound("beltot_price_machinegunsdown");
level.price anim_single_solo(level.price, "beltot_price_machinegunsdown");

	level.maxfriendlies = 3;

	objective_state(3, "done");

wait(2);

	objective_add(4, "active", &"EASTYORKS_OBJ4", (864, 3024, 32));
	objective_current(4);

}

cleanuphq1()
{

clhq1trig = getent("mineclean1", "targetname");
clhq1trig waittill("trigger");

//	playfx (level._effect["tank_impact_dirt"], level.player.origin + (0, 0, 0));
	playfx (level._effect["eldaba_tower_explosion"], level.player.origin + (200, -200, 0));

thisbangsound = getent("minefx1alpha", "targetname");

	thisbangsound playsound("explo_mine");

radiusDamage ((592, 2800, 32), 300, 300, 100);
radiusDamage ((-528, 1800, 16), 300, 300, 100);
radiusDamage ((736, 2712, 176), 300, 300, 100);

	earthquake(0.3, 3, level.player.origin, 1024);

//setblur (8, 1.0);

wait(2);

//setblur (0, 3.0);

wait(2);

}

savegame6()
{

save6trig = getent("save6", "targetname");
save6trig waittill("trigger");

autosave(6);

}

savegame7()
{

save7trig = getent("save7", "targetname");
save7trig waittill("trigger");

wait(1);

autosave(7);

wait(3);

		//turn BC on
		battlechatterOn ("allies");

}

reduce1()
{

thin1trig = getent("thinout1", "targetname");
thin1trig waittill("trigger");

	level.maxfriendlies = 2;

level.price.ignoreme = true;
level.price.pacifist = true;

}

outofway3()
{

move4trig = getent("specmove4", "targetname");
move4trig waittill("trigger");

level.price.ignoreme = true;
level.price.pacifist = true;
pricenode5 = getnode("pricehere5", "targetname");
level.price setgoalnode(pricenode5);

level.macgregor.ignoreme = true;
level.macgregor.pacifist = true;
macgregornode5 = getnode("macgregorhere5", "targetname");
level.macgregor setgoalnode(macgregornode5);

}

backtochain3()
{

moveback3trig = getent("moveback3", "targetname");
moveback3trig waittill("trigger");

chain_off("8");
chain_on("9");

wait(0.5);

axisai = getaiarray ("axis");
		for (i=0;i<axisai.size;i++)
		{
			if(isalive(axisai[i]))
			{
//				axisai[i] dodamage(axisai[i].health + 1, (0,0,0));
				axisai[i] doom();
								
			}
		}

cleanally2 = getentarray ("tunnelally", "script_noteworthy");
		for (i=0;i<cleanally2.size;i++)
		{
			if(isalive(cleanally2[i]))
			{
//				cleanally2[i] dodamage(cleanally2[i].health + 1, (0,0,0));
				cleanally2[i] doom();
								
			}
		}

//wait(1);

level.price.ignoreme = false;
level.price.pacifist = false;
level.price setgoalentity(level.player);

level.macgregor.ignoreme = false;
level.macgregor.pacifist = false;
level.macgregor setgoalentity(level.player);

//wait(0.5);

	level.maxfriendlies = 5;

}

teleportation()
{

tele1trig = getent("teleport1", "targetname");
tele1trig waittill("trigger");

telenode1 = getnode("tele1", "targetname");
telenode2 = getnode("tele2", "targetname");

price = getent("price", "targetname");
macgregor = getent("macgregor", "targetname");

price teleport(telenode1.origin);
macgregor teleport(telenode2.origin);

price setgoalnode(telenode1);
macgregor setgoalnode(telenode2);
}

tunnels()
{

tunnel1trig = getent("tunnelstart", "targetname");
tunnel1trig waittill("trigger");

axisai = getaiarray ("axis");
		for (i=0;i<axisai.size;i++)
		{
			if(isalive(axisai[i]))
			{
//				axisai[i] dodamage(axisai[i].health + 1, (0,0,0));
				axisai[i] doom();
								
			}
		}

cleanally1 = getentarray ("cleanme", "script_noteworthy");
		for (i=0;i<cleanally1.size;i++)
		{
			if(isalive(cleanally1[i]))
			{
//				cleanally1[i] dodamage(cleanally1[i].health + 1, (0,0,0));
				cleanally1[i] doom();
								
			}
		}

chain_off("7");
chain_on("8");

fuego2 = getent("chairfire1", "targetname");
fuego2 stoploopsound("medfire");

}

cleanchain()
{

tunnelchain1trig = getent("chainclean1", "targetname");
tunnelchain1trig waittill("trigger");

//not used anymore so spawn another fx instead

playfx (level._effect["tunnel_dust_duhoc"], (-384, 1928, -312));
level.player playsound("distant_explosion_triggered");

earthquake(0.2, 2, level.player.origin, 1024);

		//turn BC off
		battlechatterOff ("allies");

}

numbersup()
{

outtunnel1trig = getent("restock1", "targetname");
outtunnel1trig waittill("trigger");

level.price.ignoreme = false;
level.price.pacifist = false;

	level.maxfriendlies = 5;

wait(3);

		//turn BC on
		battlechatterOn ("allies");

}

hitdoor()
{

hitdoor1trig = getent("smack1", "targetname");
hitdoor1trig waittill("trigger");


hint1trig = getent("door2hint", "targetname");
hint1trig triggeroff();
}

mr_rpg()
{

rpg1trig = getent("rpg1", "targetname");
rpg1trig waittill("trigger");

//make sure previous spawners are very very dead
oldaxis1 = getentarray ("firstlot", "script_noteworthy");
		for (i=0;i<oldaxis1.size;i++)
		{
			if(isalive(oldaxis1[i]))
			{
//				oldaxis1[i] dodamage(oldaxis1[i].health + 1, (0,0,0));
				oldaxis1[i] doom();
								
			}
		}

rpgbloke1 = getent("rpgman1", "script_noteworthy");

wait(5);

rpgbloke1 stalingradspawn();
rpgbloke1.ignoreme = true;
rpgbloke1.radius = 4;

level.player playsound("toujane_bs1_panzershreck");

wait(4);

rpgbloke1.ignoreme = false;

}

switchto10()
{

switch10trig = getent("chain10on", "targetname");
switch10trig waittill("trigger");

chain_off("9");
chain_on("10");

wait(1);

autosave(8);

}

outofway4()
{

move5trig = getent("specmove5", "targetname");
move5trig waittill("trigger");

pricenode6 = getnode("pricehere6", "targetname");
macgregornode6 = getnode("macgregorhere6", "targetname");

level.price.pacifist = true;
level.price.ignoreme = true;

level.macgregor.pacifist = true;
level.macgregor.ignoreme = true;

//level.price playsound("alamein_prc_thisisit");
level.price anim_single_solo(level.price, "alamein_prc_thisisit");

level.price setgoalnode(pricenode6);

level.macgregor setgoalnode(macgregornode6);

}

headquarters()
{

hqtrig = getent("hq", "targetname");
hqtrig waittill("trigger");

wait(5);

hqmen = getentarray("hqmen", "script_noteworthy");
	for(i=0;i<hqmen.size;i++)
	{
 	       if(isalive(hqmen[i]))
		{
			hqmen[i] waittill("death");
		}
	}

level.price thread maps\_anim::anim_loop_solo (level.price, "talk_temp", undefined, "stop_idle");


	level.maxfriendlies = 3;

	objective_state(4, "done");

chain_off("10");
chain_on("11");

wait(2);

	objective_add(5, "active", &"EASTYORKS_OBJ5", (2592, 2864, 32));
	objective_current(5);

axisai = getaiarray ("axis");
		for (i=0;i<axisai.size;i++)
		{
			if(isalive(axisai[i]))
			{
//				axisai[i] dodamage(axisai[i].health + 1, (0,0,0));
				axisai[i] doom();
								
			}
		}

rendezvous1 = getent("regroup1", "targetname");
rendezvous1 triggeron();

		//turn BC off
		battlechatterOff ("allies");

wait(1);

autosave(9);

}

bad_rendezvous()
{

rendezvous1 = getent("regroup1", "targetname");
rendezvous1 waittill("trigger");

//Price - welldone chaps!
//level.price playsound("breakout_pri_wedidit");
level.price anim_single_solo(level.price, "breakout_pri_wedidit");

	objective_state(5, "done");

level.player.ignoreme = true;

wait(3);

level.price notify("stop_idle");

makehole1 = getent("tankblast1", "targetname");
makehole2 = getent("tankblast2", "targetname");
makehole3 = getent("tankblast3", "targetname");
//makefire1 = getent("tankfire1", "targetname");
//makefire2 = getent("tankfire2", "targetname");

playfx (level._effect["exp_pack_doorbreach"], makehole1.origin + (0, 0, 0));
playfx (level._effect["exp_pack_doorbreach"], makehole2.origin + (0, 0, 0));
playfx (level._effect["barrelExp"], makehole3.origin + (0, 0, 0));

makehole1 playsound("building_explosion1");
earthquake(0.5, 3, level.player.origin, 1024);


chain_off("11");

wait(0.5);

aimathead = getent("tableleg", "targetname");
aimathead moveto(level.player.origin +(0, 0, 68), 0.5);
level.player playsound("whizby_triggered");

chain_on("10");

thatwall = getent("tankhole", "targetname");
thatwall hide();
thatwall movez(-1500, 0.5);
thatwall connectpaths();

thatshutter = getent("tankshutters", "targetname");
thatshutter hide();
thatshutter movez(-1500, 0.5);
thatshutter connectpaths();

wait(0.5);

//setblur (8, 1.0);

aimathead hide();

wait(0.5);

aimathead movez(-15000, 0.5);

	maps\_fx::loopfx("grenade_smoke", (2968, 3088, 48), 1, (2968, 3088, 148));
	maps\_fx::loopfx("building_fire_small", (2924, 3100, 44), 1, (2924, 3100, 64));
	maps\_fx::loopfx("flame_small_em", (2884, 2920, 40), 1, (2884, 2920, 140));
	maps\_fx::loopfx("flame_small_em", (2776, 3024, 48), 1, (2776, 3024, 148));

wait(1);

//setblur (0, 3.0);

door4 = getent("door4", "targetname");
door4 rotateto((0, -90, 0), 1);
door4 connectpaths();

//macgregor
level.macgregor playsound("beltot_mcg_bloodyhell");
//no anim - player can't see

wait(2);

level.player.ignoreme = false;

	respawners = getentarray("axis10","targetname");
	level thread maps\_spawner::spawnerflood_spawn(respawners);
	for(i=0;i<respawners.size;i++)
	{
  	if(isdefined(respawners[i]))
		{
			respawners[i] dospawn();
		}
	}

}

teleportation2()
{

// just to make sure the buggers go where they're supposed to and stay - though I've sorted it anyhow

tele2trig = getent("movecertain1", "targetname");
tele2trig waittill("trigger");

pricenode6 = getnode("pricehere6", "targetname");
macgregornode6 = getnode("macgregorhere6", "targetname");

level.price.pacifist = true;
level.price.ignoreme = true;

level.macgregor.pacifist = true;
level.macgregor.ignoreme = true;

level.price teleport(pricenode6.origin);
level.macgregor teleport(macgregornode6.origin);

level.price setgoalnode(pricenode6);
level.macgregor setgoalnode(macgregornode6);

rally1trig = getent("rally1", "targetname");
rally1trig waittill("trigger");

}

rendezvous2()
{

rendezvous1 = getent("regroup1", "targetname");
rendezvous1 waittill("trigger");

wait(4);

level.price.pacifist = true;
level.price.ignoreme = true;

level.macgregor.pacifist = true;
level.macgregor.ignoreme = true;

pricenode7 = getnode("pricehere7", "targetname");
macgregornode7 = getnode("macgregorhere7", "targetname");

level.price setgoalnode(pricenode7);
level.macgregor setgoalnode(macgregornode7);

wait(3);

	objective_add(6, "active", &"EASTYORKS_OBJ6", (1048, 1864, 16));
	objective_current(6);

wait(4);

//price
//level.price playsound("breakout_pri_regrouplads");
	level.price anim_single_solo(level.price, "breakout_pri_regrouplads");

level.price waittill("goal");

wait(2);

level.price thread maps\_anim::anim_loop_solo (level.price, "talk_temp", undefined, "stop_idle2");

wait(1);

rally1trig = getent("rally1", "targetname");
rally1trig triggeron();

//made the trigger bigger cos PriceAI still doesn't go to exactly the scripted location - for no reason other than to jerk me about
// after giving the actor in Radiant a small script_radius seemed to have solved this problem. Odd it didn't occur with the level.price.radius = 32; in scripting
//have now made the trigger smaller again

}

the_plan()
{

rally1trig = getent("rally1", "targetname");
rally1trig waittill("trigger");

//price has a quick chat et al

//any ally or just player
level.player playsound("breakout_bs4_antitankweapon");

	objective_state(6, "done");

wait(3);

//price
//level.price playsound("breakout_pri_killtanknag");
	level.price anim_single_solo(level.price, "breakout_pri_killtanknag");
wait(1);

level.price thread maps\_anim::anim_loop_solo (level.price, "talk_temp", undefined, "stop_idle2");

wait(3);

//other door opens and killspawn16 comes on

door3 = getent("door3", "targetname");
door3 rotateto((0, -90, 0), 3);
door3 connectpaths();

	objective_add(7, "active", &"EASTYORKS_OBJ7", (2936, 3016, 112));
	objective_current(7);

wait(2);

thebomb1 = getent("bomb1", "targetname");
thebomb1 show();

stop16trig = getent("stopspawn16", "targetname");
stop16trig triggeron();

wait(3);

	//turn BC on
	battlechatterOn ("allies");

level.price notify("stop_idle2");

//wait(2);

//	objective_state(7, "done");

wait(3);

		//turn BC off
		battlechatterOff ("allies");

//level.price playsound("alamein_prc_intothetunnel");
	level.price anim_single_solo(level.price, "alamein_prc_intothetunnel");

door5 = getent("door5", "targetname");
door5 rotateto((0, 0, 110), 3);

wait(2);

	objective_add(8, "active", &"EASTYORKS_OBJ8", (5712, 2272, -288));
	objective_current(8);

priceextra2 = getnode("pextra2", "targetname");
level.price setgoalnode(priceextra2);

macextra2 = getnode("mextra2", "targetname");
level.macgregor setgoalnode(macextra2);

}

tankhere()
{

rendezvous1 = getent("regroup1", "targetname");
rendezvous1 waittill("trigger");
rendezvous1 notify ("trigger");

wait(2);

tanky = getent("mybigtank1", "targetname");
//	tanky = maps\_vehicle::waittill_vehiclespawn("1");
maps\_vehicle::scripted_spawn(1);


//it's not going anywhere so no paths

}

tankbomb()
{

bombtrig1 = getent("bomb1trig", "targetname");
bombtrig1 waittill("trigger");

pricenode8 = getnode("pricehere8", "targetname");
macgregornode8 = getnode("macgregorhere8", "targetname");

level.price setgoalnode(pricenode8);
level.macgregor setgoalnode(macgregornode8);

	clearance = getentarray("sweepup","targetname");
	for(i=0;i<clearance.size;i++)
	{
  	if(isdefined(clearance[i]))
		{
			clearance[i] dospawn();
		}
	}

thebomb1 = getent("bomb1", "targetname");
thebomb1 hide();

thebomb1 movez(-15000,0.5);

bombtrig1 triggeroff();

thebomb2 = getent("bomb2", "targetname");
thebomb2 show();

	thebomb2 playSound( "explo_plant_no_tick" );
	thebomb2 playLoopSound( "bomb_tick" );

	level.bombstopwatch = maps\_utility::getstopwatch(60);//setClock( level.explosiveplanttime, 60, "hudStopwatch", 64, 64 ); // count down for 10 of 60 seconds, size is 64x64
	wait ( level.explosiveplanttime );
	level.bombstopwatch destroy();

	thebomb2 hide();
	thebomb2 stoploopsound ("bomb_tick");
//	thebomb2 movez(-15000,0.5);

	earthquake( 0.25, 2, level.player.origin, 1000 );
	
//	thebomb2 delete();

tanky = getent("mybigtank1", "targetname");
radiusdamage(tanky.origin, 200, 9999, 50);

playfx (level._effect["eldaba_tower_explosion"], (3192, 3016, 72));
thebomb2 playsound("artillery_explosion");

	maps\_fx::loopfx("higgens_fire", (3192, 3016, 72), 1, (3192, 3016, 112), undefined, undefined, 60);
/*
//Moved before tank scripts
//wait(2);

//	objective_state(7, "done");

wait(3);

		//turn BC off
		battlechatterOff ("allies");

//level.price playsound("alamein_prc_intothetunnel");
	level.price anim_single_solo(level.price, "alamein_prc_intothetunnel");

door5 = getent("door5", "targetname");
door5 rotateto((0, 0, 110), 3);

wait(2);

	objective_add(8, "active", &"EASTYORKS_OBJ8", (5712, 2272, -288));
	objective_current(8);

priceextra2 = getnode("pextra2", "targetname");
level.price setgoalnode(priceextra2);

macextra2 = getnode("mextra2", "targetname");
level.macgregor setgoalnode(macextra2);
*/
}

pastfield()
{

pastfieldtrig1 = getent("awayfield", "targetname");
pastfieldtrig1 waittill("trigger");

		//turn BC on
		battlechatterOn ("allies");

	afieldblast = getent("awayfieldbang", "targetname");

	afieldblast playsound("shell_incoming");

wait(2);
	playfx (level._effect["spitfire_bomb_dirt"], afieldblast.origin + (0, 0, 0));
	afieldblast playsound("artillery_explosion");

	earthquake(0.4, 3, level.player.origin, 1024);

}

priceshutit()
{

priceofftrig1 = getent("priceoff1", "targetname");
priceofftrig1 waittill("trigger");

	level.price setBattleChatter(false);

}

intotunnel()
{

insidetrig1 = getent("getintunnel", "targetname");
insidetrig1 waittill("trigger");

		//turn BC off
		battlechatterOff ("allies");

//level.price playsound("alamein_prc_intothetunnel");
	level.price anim_single_solo(level.price, "alamein_prc_intothetunnel");
}

insidemain1()
{

insidemtrig1 = getent("inmainhouse", "targetname");
insidemtrig1 waittill("trigger");

//level.macgregor playsound("breakout_mcg_moveout");
	level.macgregor anim_single_solo(level.macgregor, "breakout_mcg_moveout");

}

ambushedup()
{

ambtrig1 = getent("lookout", "targetname");
ambtrig1 waittill("trigger");

	level.price setBattleChatter(false);

level.price playsound("cross_bs1_lookambush");

wait(1.5);

	playfx (level._effect["exp_pack_doorbreach"], level.player.origin + (0, 0, 0));
	level.player playsound("explo_metalgate");

	earthquake(0.2, 2, level.player.origin, 1024);

//setblur (5, 1.0);

wait(2);

//setblur (0, 3.0);

wait(2);

	level.price setBattleChatter(true);

fuego3 = getent("truckfire1", "targetname");
fuego3 playloopsound("bigfire");

}

keepbloodystill()
{

wait(7.5);
level.player freezeControls(true);
}

grayson()
{

shut_that_door = getent("larry_grayson", "targetname");
shut_that_door waittill("trigger");

//it's funny if you're a Brit .... and over 30 .... and sad ;P

door5 = getent("door5", "targetname");
door5 rotateto((0, 0, 0), 0.5);

pricenode9 = getnode("pricehere9", "targetname");
macgregornode9 = getnode("macgregorhere9", "targetname");

level.price teleport(pricenode9.origin);
level.macgregor teleport(macgregornode9.origin);

level.price setgoalnode(pricenode9);
level.macgregor setgoalnode(macgregornode9);

shutsound = getent("doorslam", "targetname");

wait(0.5);

shutsound playsound("wood_door_kick");

level.maxfriendlies = 3;

chain_off("10");


fuego1 = getent("carfire1", "targetname");
fuego1 stoploopsound("bigfire");

fuego3 = getent("truckfire1", "targetname");
fuego3 stoploopsound("bigfire");

wait(1);

autosave(10);

}

secondtunnel()
{

moretunnel = getent("tunnel2", "targetname");
moretunnel waittill("trigger");

//wait(0.05);

//objective_state(7, "done");
chain_on("12");

cleanally3 = getentarray ("cleanme3", "script_noteworthy");
		for (i=0;i<cleanally3.size;i++)
		{
			if(isalive(cleanally3[i]))
			{
				cleanally3[i] doom();
								
			}
		}

//shouldn't be any axis left but can't help to make sure

axisai = getaiarray ("axis");
		for (i=0;i<axisai.size;i++)
		{
			if(isalive(axisai[i]))
			{
//				axisai[i] dodamage(axisai[i].health + 1, (0,0,0));
				axisai[i] doom();
								
			}
		}

wait(2);

	objective_state(7, "done");

wait(3);

	objective_state(8, "done");

wait(2);

		//turn BC on
		battlechatterOn ("allies");

	objective_add(9, "active", &"EASTYORKS_OBJ9", (11864, 3540, -32));
	objective_current(9);

}

mgs()
{

rbgunners = getent("mghere", "targetname");
rbgunners waittill("trigger");

rbgs = getent("mghere1a", "targetname");

	playfx (level._effect["tank_impact_dirt"], rbgs.origin + (0, 0, 0));
	rbgs playsound("grenade_explode_dirt");
	radiusdamage(rbgs.origin, 400, 150, 10);
	earthquake(0.3, 2, level.player.origin, 1024);

		//turn BC off
		battlechatterOff ("allies");

//setblur (4, 1.0);

wait(1);

//setblur (0, 1.0);

wait(2);

level.player playsound("eldaba_bs3_findcover");

wait(2);

//level.price playsound("alamein_prc_machinegun");
level.price anim_single_solo(level.price, "alamein_prc_machinegun");

wait(4);

level.macgregor playsound("eldaba_bs1_useasmokegrenade");

wait(4);

//level.price playsound("alamein_prc_knockoutmg");
level.price anim_single_solo(level.price, "alamein_prc_knockoutmg");

wait(4);

		//turn BC on
		battlechatterOn ("allies");

}

flanksound()
{

upgun = getent("flankmg", "targetname");
upgun waittill("trigger");

	level.macgregor setBattleChatter(false);

level.macgregor playsound("eldaba_bs1_holdon");

wait(1);

minebang1 = getent("minefx1", "targetname");

	playfx (level._effect["tank_impact_dirt"], minebang1.origin + (0, 0, 0));
	minebang1 playsound("grenade_explode_dirt");
	earthquake(0.2, 2, minebang1.origin, 1024);

wait(3);

	level.macgregor setBattleChatter(true);

}

bunker1fx1()
{

bk1trig = getent("bunk1fxt1", "targetname");
bk1trig waittill("trigger");

bk1fx1 = getent("bunk1fx1", "targetname");

playfx (level._effect["tunnel_dust_duhoc"], (bk1fx1.origin));
level.player playsound("distant_explosion_triggered");

earthquake(0.2, 2, level.player.origin, 1024);

//setblur (8, 1.0);

wait(1);

//setblur (0, 1.0);

wait(6);

thread bunker1fx1();

}

bunker1fx2()
{

bk2trig = getent("bunk1fxt2", "targetname");
bk2trig waittill("trigger");

bk1fx2 = getent("bunk1fx2", "targetname");

playfx (level._effect["tunnel_dust_duhoc"], (bk1fx2.origin));
level.player playsound("distant_explosion_triggered");

earthquake(0.2, 2, level.player.origin, 1024);

//setblur (8, 1.0);

wait(1);

//setblur (0, 1.0);

wait(6);

thread bunker1fx1();

}

roundback1fx2()
{

rback2trig = getent("rback1fxt2", "targetname");
rback2trig waittill("trigger");

rback1fxt2 = getent("rback1fx2", "targetname");

playfx (level._effect["tank_impact_dirt"], (rback1fxt2.origin));
rback1fxt2 playsound("grenade_explode_dirt");
earthquake(0.3, 2, level.player.origin, 1024);

//setblur (8, 1.0);

wait(1);

//setblur (0, 1.0);

}

roundback1fx3()
{

rback3trig = getent("rback1fxt3", "targetname");
rback3trig waittill("trigger");

rback1fxt3 = getent("rback1fx3", "targetname");

playfx (level._effect["tank_impact_dirt"], (rback1fxt3.origin));
rback1fxt3 playsound("artillery_explosion");
earthquake(0.5, 4, level.player.origin, 1024);
radiusdamage(rback1fxt3.origin, 400, 150, 10);

//setblur (6, 1.0);

wait(3);

//setblur (0, 3.0);

}

maintunnelfx1()
{

mt1trig = getent("bunk2fxt1", "targetname");
mt1trig waittill("trigger");

mtfx1 = getent("bunk2fx1", "targetname");

playfx (level._effect["tunnel_dust_duhoc"], (mtfx1.origin));
mtfx1 playsound("distant_explosion_triggered");
earthquake(0.2, 2, mtfx1.origin, 1024);

//setblur (3, 1.0);

wait(1);

//setblur (0, 1.0);

}

maintunnelfx2()
{

mt2trig = getent("bunk2fxt2", "targetname");
mt2trig waittill("trigger");

mtfx2 = getent("bunk2fx2", "targetname");

playfx (level._effect["tunnel_dust_duhoc"], (mtfx2.origin));
mtfx2 playsound("distant_explosion_triggered");
earthquake(0.2, 2, mtfx2.origin, 1024);

//setblur (3, 1.0);

wait(1);

//setblur (0, 1.0);

wait(6);

thread maintunnelfx2();

}

maintunnelfx3()
{

mt3trig = getent("bunk2fxt3", "targetname");
mt3trig waittill("trigger");

mtfx3 = getent("bunk2fx3", "targetname");

playfx (level._effect["tunnel_dust_duhoc"], (mtfx3.origin));
mtfx3 playsound("distant_explosion_triggered");
earthquake(0.2, 2, mtfx3.origin, 1024);

//setblur (3, 1.0);

wait(1);

//setblur (0, 1.0);

wait(6);

thread maintunnelfx3();

}

maintunnelfx4()
{

mt4trig = getent("bunk2fxt4", "targetname");
mt4trig waittill("trigger");

mtfx4 = getent("bunk2fx3", "targetname");

playfx (level._effect["tunnel_dust_duhoc"], (mtfx4.origin));
mtfx4 playsound("distant_explosion_triggered");
earthquake(0.2, 2, mtfx4.origin, 1024);

//setblur (5, 1.0);

wait(1);

//setblur (0, 1.0);

wait(6);

thread maintunnelfx4();

}

maintunnelfx5()
{

mt5trig = getent("bunk2fxt5", "targetname");
mt5trig waittill("trigger");

mtfx5 = getent("bunk2fx5", "targetname");

playfx (level._effect["tunnel_dust_duhoc"], (mtfx5.origin));
mtfx5 playsound("distant_explosion_triggered");
earthquake(0.2, 2, mtfx5.origin, 1024);

//setblur (5, 1.0);

wait(1);

//setblur (0, 1.0);

wait(6);

thread maintunnelfx5();

}

maintunnelfx6()
{

mt6trig = getent("bunk2fxt6", "targetname");
mt6trig waittill("trigger");

mtfx6 = getent("bunk2fx6", "targetname");

playfx (level._effect["tunnel_dust_duhoc"], (mtfx6.origin));
mtfx6 playsound("distant_explosion_triggered");
earthquake(0.2, 2, mtfx6.origin, 1024);

door6 = getent("door6", "targetname");
door6 rotateto((0, 0, 0), 1);

//setblur (5, 1.0);

wait(1);

//setblur (0, 1.0);

}

maintunnelfx7()
{

mt7trig = getent("bunk2fxt7", "targetname");
mt7trig waittill("trigger");

mtfx7 = getent("bunk2fx7", "targetname");

playfx (level._effect["tunnel_dust_duhoc"], (mtfx7.origin));
mtfx7 playsound("distant_explosion_triggered");
earthquake(0.2, 2, mtfx7.origin, 1024);

//setblur (3, 1.0);

wait(3);

//setblur (0, 1.0);

wait(6);

thread maintunnelfx7();

}

watchmines1()
{

mwatch1trig = getent("minewatch1", "targetname");
mwatch1trig waittill("trigger");

level.player playsound("watchformines");

wait(6);

thread watchmines1();

}

watchmines2()
{

mwatch2trig = getent("minewatch2", "targetname");
mwatch2trig waittill("trigger");

level.player playsound("watchformines");

wait(6);

thread watchmines2();

}

watchmines3()
{

mwatch3trig = getent("minewatch3", "targetname");
mwatch3trig waittill("trigger");

level.player playsound("watchformines");

wait(6);

thread watchmines3();

}

watchmines4()
{

mwatch4trig = getent("minewatch4", "targetname");
mwatch4trig waittill("trigger");

level.player playsound("watchformines");

wait(6);

thread watchmines4();

}

watchmines5()
{

mwatch5trig = getent("minewatch5", "targetname");
mwatch5trig waittill("trigger");

level.player playsound("watchformines");

wait(6);

thread watchmines5();

}

finaleroof()
{

finalerooftrig = getent("churchroofgo", "targetname");
finalerooftrig waittill("trigger");

level.macgregor playsound("eldaba_mac_flankright2");
                       level.macgregor anim_single_solo(level.macgregor, "mac_talk1");

myspit3noise = getent("spit3noise", "targetname");
myspit3noise playsound("yorks_flyby");

chgatehinttrig = getent("gatehint", "targetname");
chgatehinttrig triggeron();

myspit3 = getent("spit3", "targetname");
myspit3 show();

myspit3end = getent("spit3end", "targetname");
myspit3 moveto(myspit3end.origin, 3.2);

wait(2);

roofblast1 = getent("roof1", "targetname");
roofblast2 = getent("roof2", "targetname");

playfx (level._effect["eldaba_tower_explosion"], (roofblast1.origin));
roofblast1 playsound("building_explosion1");

wait(0.2);

playfx (level._effect["tank_explosion_libya"], (roofblast2.origin));
roofblast1 playsound("building_explosion1");
earthquake(0.3, 4, level.player.origin, 1024);

wait(0.3);

finroof = getentarray ("chroof1", "targetname");
		for (i=0;i<finroof.size;i++)
		{
			if(isdefined(finroof[i]))
			{
//				finroof[i] movez(-1500, 0.5);
				finroof[i] delete();
								
			}
		}

wait(0.5);


playfx (level._effect["demolition_dust_base"], roofblast2.origin + (0, 0, -300));

wait(1);

myspit3 hide();
myspit3 movez(-15000, 1);

wait(4);

playfx (level._effect["demolition_dust_base"], roofblast2.origin + (0, 0, -300));

wait(4);

playfx (level._effect["demolition_dust_base_after"], roofblast2.origin + (0, 0, -300));

wait(7);

playfx (level._effect["demolition_dust_base_after"], roofblast2.origin + (0, 0, -300));

}

watchmines6()
{

mwatch6trig = getent("minewatch6", "targetname");
mwatch6trig waittill("trigger");

level.player playsound("watchformines");

wait(6);

thread watchmines6();

}

watchmines7()
{

mwatch7trig = getent("minewatch7", "targetname");
mwatch7trig waittill("trigger");

level.player playsound("watchformines");

wait(6);

thread watchmines7();

}

churchgates()
{

chgatetrig = getent("gatesopen", "targetname");
chgatetrig waittill("trigger");

		battlechatterOff ("allies");

level.player playsound("wood_door_kick");

chgate1 = getentarray("gate1", "targetname");
	for (i=0;i<chgate1.size;i++)
		{
			if(isdefined(chgate1[i]))
			{
			chgate1[i] rotateto((0, 90, 0), 2);
			chgate1[i] connectpaths();					
			}
		}

chgate2 = getentarray("gate2", "targetname");
	for (i=0;i<chgate2.size;i++)
		{
			if(isdefined(chgate2[i]))
			{
			chgate2[i] rotateto((0, -90, 0), 2.2);
			chgate2[i] connectpaths();					
			}
		}

chgatetrig triggeroff();

wait(2);

level.macgregor playsound("matmata_mcg_gateisopen");
//no anim player - can't see him

chain_off("13");
chain_on("14");

level.price setgoalentity(level.player);
level.macgregor setgoalentity(level.player);


wait(3);

		battlechatterOn ("allies");

//wait(5);

//level.price.ignoreme = true;
//level.macgregor.ignorme = true;
level.price.pacifist = false;
level.macgregor.pacifist = false;

}

gatethruhint()
{

chgatehinttrig = getent("gatehint", "targetname");
chgatehinttrig waittill("trigger");

		battlechatterOff ("allies");

level.macgregor playsound("matmata_mcg_opengate");
//	level.macgregor anim_single_solo(level.macgregor, "matmata_mcg_opengate");
wait(3);

//level.price playsound("newvillers_pri_davismoveup");
	level.price anim_single_solo(level.price, "davismoveup");

		battlechatterOn ("allies");

}

gatethruhint1()
{

chgatehint1trig = getent("gatehint1", "targetname");
chgatehint1trig waittill("trigger");

level.macgregor playsound("matmata_mcg_opengate");
//	level.macgregor anim_single_solo(level.macgregor, "matmata_mcg_opengate");

}

playerinchurch()
{

playerinchurchtrig = getent("inchurch", "targetname");
playerinchurchtrig waittill("trigger");

churchdoor1 = getent("chdoor1", "targetname");
churchdoor1 rotateto((0, 0, 0), 0.5);

wait(0.3);

churchdoornoise = getent("churchdoora", "targetname");

churchdoornoise playsound("wood_door_kick");

wait(1);

radiusdamage((12936, 3552, 560), 400, 400, 400);

chain_off("14");
chain_on("15");


	churchdefs1 = getentarray("churchdef","script_noteworthy");
	for(i=0;i<churchdefs1.size;i++)
	{
  	if(isalive(churchdefs1[i]))
		{
			churchdefs1[i] waittill("death");
		}
	}

wait(2);

	objective_state(9, "done");

churchstarttrig = getent("churchclear", "targetname");
churchstarttrig triggeron();

//quick check to make sure no axis got missed

axisai = getaiarray ("axis");
		for (i=0;i<axisai.size;i++)
		{
			if(isalive(axisai[i]))
			{
//				axisai[i] dodamage(axisai[i].health + 1, (0,0,0));
				axisai[i] doom();
								
			}
		}

}

part2()
{

part2trig = getent("intopart2", "targetname");
part2trig waittill("trigger");

	level.price setBattleChatter(false);
	level.macgregor setBattleChatter(false);

chain_off("12");
chain_on("13");

myspit2noise = getent("spit2noise", "targetname");
myspit2noise playsound("yorks_flyby");

myspit2 = getent("spit2", "targetname");
myspit2 show();

myspit2end = getent("spit2end", "targetname");
myspit2 moveto(myspit2end.origin, 3);

wait(2);

level.price setgoalentity(level.player);
level.macgregor setgoalentity(level.player);

wait(1);

level.maxfriendlies = 5;

myspit2 hide();
myspit2 movez(-15000, 1);

wait(0.2);

//level.price playsound("matmata_pri_timetoleave");
	level.price anim_single_solo(level.price, "matmata_pri_timetoleave");

}

tun2d1()
{

tun2d1trig = getent("tun2dust1a", "targetname");
tun2d1trig waittill("trigger");

tun2d1 = getent("tun2dust1", "targetname");

playfx (level._effect["tunnel_dust_duhoc"], (tun2d1.origin));
tun2d1 playsound("distant_explosion_triggered");
earthquake(0.2, 2, tun2d1.origin, 1024);

//setblur (3, 1.0);

wait(1);

//setblur (0, 1.0);

wait(6);

thread tun2d1();

}

tun2d2()
{

tun2d2trig = getent("tun2dust2a", "targetname");
tun2d2trig waittill("trigger");

tun2d2 = getent("tun2dust2", "targetname");

playfx (level._effect["tunnel_dust_duhoc"], (tun2d2.origin));
tun2d2 playsound("distant_explosion_triggered");
earthquake(0.2, 2, tun2d2.origin, 1024);

//setblur (3, 1.0);

wait(1);

//setblur (0, 1.0);

wait(6);

thread tun2d2();

}

tun2d3()
{

tun2d3trig = getent("tun2dust3a", "targetname");
tun2d3trig waittill("trigger");

tun2d3 = getent("tun2dust3", "targetname");

playfx (level._effect["tunnel_dust_duhoc"], (tun2d3.origin));
tun2d3 playsound("distant_explosion_triggered");
earthquake(0.2, 2, tun2d3.origin, 1024);

//setblur (3, 1.0);

wait(1);

//setblur (0, 1.0);

wait(6);

thread tun2d3();

}

getchurch()
{

churchhinttrig = getent("churchhint", "targetname");
churchhinttrig waittill("trigger");

		battlechatterOff ("allies");

//level.price playsound("newvillers_pri_capturechurch");
	level.price anim_single_solo(level.price, "newvillers_pri_capturechurch");

wait(2);

churchhint1 = getent("chhint1", "targetname");

playfx (level._effect["sandbag_explosion"], churchhint1.origin +(0 ,0 ,0));
churchhint1 playsound("grenade_explode_dirt");
earthquake(0.2, 2, level.player.origin, 1024);

//setblur (3, 1.0);

wait(1);

//setblur (0, 1.0);

		battlechatterOn ("allies");

}

rallypointhint()
{

rallyhinttrig = getent("rallyhint1", "targetname");
rallyhinttrig waittill("trigger");

//level.price playsound("alamein_prc_ontotherallypoint");
	level.price anim_single_solo(level.price, "alamein_prc_ontotherallypoint");

wait(2);

autosave(11);

}

moveuphint()
{

mcghinttrig = getent("mcghint1", "targetname");
mcghinttrig waittill("trigger");

mcghintbang = getent("mcghint1a", "targetname");

playfx (level._effect["spitfire_bomb_dirt"], (mcghintbang.origin));
mcghintbang playsound("artillery_explosion");
earthquake(0.3, 2, level.player.origin, 1024);

//setblur (3, 1.0);

wait(1);

//setblur (0, 1.0);

wait(1);

level.macgregor playsound("decoytrench_mcg_moveforward");

wait(2);

roofblast1 = getent("roof1", "targetname");
roofblast1 playsound("church_bells");

}

tochurchmove()
{

tochurchmovetrig = getent("chapsmove", "targetname");
tochurchmovetrig waittill("trigger");

pricenode10 = getnode("tochurchprice1", "targetname");
macgregornode10 = getnode("tochurchmac1", "targetname");

level.price.ignoreme = true;
level.macgregor.ignorme = true;
level.price.pacifist = true;
level.macgregor.pacifist = true;

level.price setgoalnode(pricenode10);
level.macgregor setgoalnode(macgregornode10);

befchu1 = getent("befchubang1", "targetname");

	playfx (level._effect["eldaba_tower_explosion"], befchu1.origin + (0, 0, 0));
	befchu1 playsound("artillery_explosion");
	earthquake(0.3, 3, level.player.origin, 1024);

}

startchurch()
{

churchstarttrig = getent("churchclear", "targetname");
churchstarttrig waittill("trigger");

		battlechatterOff ("allies");

level.maxfriendlies = 6;

level.price.ignoreme = false;
//level.macgregor.ignorme = true;
//level.price.pacifist = false;
level.macgregor.pacifist = true;

pricenode11 = getnode("speachnode", "targetname");
macgregornode11 = getnode("radionode", "targetname");

level.price setgoalnode(pricenode11);
level.macgregor setgoalnode(macgregornode11);

wait(2);

level.player playsound("newvillers_bs3_areasecure");

autosave(12);

level.price waittill("goal");

wait(2);

level.price thread maps\_anim::anim_loop_solo (level.price, "briefing_loop", undefined, "stop_idle3");

wait(1);

level.price playsound("newvillers_pri_retaketown");
	level.price anim_single_solo(level.price, "newvillers_pri_retaketown");


wait(5);

	objective_add(10, "active", &"EASTYORKS_OBJ10", (11864, 3540, -32));
	objective_current(10);

wait(2);


finfx1 = getent("finalefx1", "targetname");

	playfx (level._effect["eldaba_tower_explosion"], finfx1.origin + (0, 0, 0));
	finfx1 playsound("artillery_explosion");
	earthquake(0.2, 2, finfx1.origin, 4096);

wait(2);

level.price playsound("yorkscounter");
	level.price anim_single_solo(level.price, "listenup");


wait(2);

level.price notify("stop_idle3");

pricenode12 = getnode("auto644", "targetname");
level.price setgoalnode(pricenode12);

wait(3);

level.macgregor waittill("goal");

level.macgregor thread maps\_anim::anim_loop_solo (level.macgregor, "radioidle", undefined, "stop_mac");

level.macgregor playsound("k5tok6");

wait(5);

level.macgregor playsound("d6comein");

wait(4);

level.macgregor playsound("k5tok6");

wait(5);

level.macgregor playsound("d6comein");

wait(1);

finfx1 = getent("finalefx1", "targetname");

	finfx1 playsound("shell_incoming");

wait(2);

	playfx (level._effect["eldaba_tower_explosion"], finfx1.origin + (0, 0, 0));
	finfx1 playsound("artillery_explosion");
	earthquake(0.2, 2, finfx1.origin, 4096);

wait(1);

northsound = getent("northnoise", "targetname");

	northsound playsound("eldaba_bs3_findcover");

wait(1);

level.macgregor playsound("k5tok6");

wait(1);

finfx4 = getent("finalefx4", "targetname");

	finfx4 playsound("shell_incoming");

wait(1);

	playfx (level._effect["spitfire_bomb_dirt"], finfx4.origin + (0, 0, 0));
	finfx4 playsound("artillery_explosion");
	earthquake(0.2, 2, finfx4.origin, 4096);

wait(1);

finfx6 = getent("finalefx6", "targetname");

	finfx6 playsound("shell_incoming");

wait(1);

	playfx (level._effect["artilleryExp_duhoc_clifftop"], finfx6.origin + (0, 0, 0));
	finfx6 playsound("artillery_explosion");
	earthquake(0.2, 2, finfx6.origin, 4096);

wait(2);


finfx3 = getent("finalefx3", "targetname");

	finfx3 playsound("distant_artillery_barrage1");


facupfinaltrig = getent("facupfinal", "targetname");
facupfinaltrig triggeron();

}

finalekickoff()
{

facupfinaltrig = getent("facupfinal", "targetname");
facupfinaltrig waittill("trigger");

northsound = getent("northnoise", "targetname");
eastsound = getent("eastnoise", "targetname");
southsound = getent("southnoise", "targetname");
westsound = getent("westnoise", "targetname");

level.macgregor playsound("d6comein");

wait(4);

level.macgregor playsound("rallyrequest");

wait(2);


northsound playsound("distant_artillery_barrage1");

wait(2);

finfx1 = getent("finalefx1", "targetname");

	playfx (level._effect["eldaba_tower_explosion"], finfx1.origin + (0, 0, 0));
	finfx1 playsound("artillery_explosion");
	earthquake(0.2, 2, finfx1.origin, 4096);

wait(3);

radiosound = getent("radionoise", "targetname");

radiosound playsound("british_arty_ontheway");

wait(2);

eastchurchfx = getent("eastfx1", "targetname");

	playfx (level._effect["eldaba_tower_explosion"], eastchurchfx.origin + (0, 0, 0));
	eastchurchfx playsound("building_explosion3");
	earthquake(0.7, 3, eastchurchfx.origin, 4096);

wait(1);

westsound playsound("toujane_bs3_gordonbennettwhat");

autosave(13);

wait(2);

//east1spawn

east1trig = getent("east1go", "script_noteworthy");
east1trig triggeron();

wait(2);

southsound playsound("toujane_bs2_counterattack");

wait(2);

//level.price playsound("matmata_pri_jerriestoeast");
	level.price anim_single_solo(level.price, "matmata_pri_jerriestoeast");

wait(2);

eastsound playsound("newvillers_bs1_heretheycome");

	objective_position(10, (13120, 3720, -16));

wait(3);

lastfxtrig = getent("lastfx", "targetname");
lastfxtrig triggeron();

		battlechatterOn ("allies");
	level.macgregor setBattleChatter(false);

wait(20);

level.macgregor playsound("k5tok6");

wait(5);


level.macgregor playsound("d6comein");

wait(5);

level.macgregor playsound("repeatrequest");

wait(10);

playfx (level._effect["sandbag_explosion"], southsound.origin + (0, 200, 0));
southsound playsound("grenade_explode_dirt");
earthquake(0.4, 2, southsound.origin, 1024);
radiusdamage(southsound.origin + (0, 200, 0), 150, 100, 10);

//setblur (3, 0.5);

wait(0.5);

//setblur (0, 1);

wait(5);

//north1spawn and activate killspawner21

north1trig = getent("north1go", "script_noteworthy");
north1trig triggeron();

wait(2);

	objective_position(10, (12184, 4456, -24));

wait(3);

level.price.pacifist = true;
level.price.ignoreme = true;
level.price setBattleChatter(false);

wait(3);

//level.price playsound("alamein_prc_incomingjerries");
	level.price anim_single_solo(level.price, "alamein_prc_incomingjerries");

wait(6);

level.price.pacifist = false;
level.price.ignoreme = false;
level.price setBattleChatter(true);

eastcleaner = getent("eastclean1", "targetname");
	playfx (level._effect["tank_explosion_libya"], eastcleaner.origin + (0, 0, 0));
	eastcleaner playsound("building_explosion1");
	earthquake(0.3, 2, eastcleaner.origin, 4096);

radiusdamage(eastcleaner.origin, 500, 400, 400);

//should not be anyone here but just make sure
radiusdamage((14520, 3568, -48), 500, 400, 400);
radiusdamage((14496, 3976, -48), 500, 400, 400);

wait(8);

playfx (level._effect["sandbag_explosion"], northsound.origin + (0, -160, 0));
northsound playsound("grenade_explode_dirt");
earthquake(0.4, 3, northsound.origin, 1024);
radiusdamage(northsound.origin + (0, -160, 0), 150, 100, 10);

//setblur (3, 0.5);

wait(0.5);

//setblur (0, 1);

wait(8);

level.macgregor playsound("d6comein");

wait(5);

radiosound playsound("rallyrequest");
//radiosound just to make sure mac is clear

wait(8);

//eastclean again just to make certain
	playfx (level._effect["tank_explosion_libya"], eastcleaner.origin + (0, 0, 0));
	eastcleaner playsound("building_explosion1");
	earthquake(0.3, 2, eastcleaner.origin, 2048);

radiusdamage(eastcleaner.origin, 500, 400, 400);

//should not be anyone here but just make sure
radiusdamage((14520, 3568, -48), 500, 400, 400);
radiusdamage((14496, 3976, -48), 500, 400, 400);

wait(1);

level.macgregor playsound("matmata_mcg_towest");

wait(3);

westwallblast = getent("westwall1", "targetname");
	playfx (level._effect["tank_explosion_libya"], westwallblast.origin + (0, 0, 0));
	westwallblast playsound("building_explosion1");
	earthquake(0.4, 3, westwallblast.origin, 4096);

wait(1);

westwall2 = getentarray ("graveyardwall1", "targetname");
		for (i=0;i<westwall2.size;i++)
		{
			if(isdefined(westwall2[i]))
			{
				westwall2[i] delete();
								
			}
		}

	playfx (level._effect["drifting"], westwallblast.origin + (0, 0, 0));


	objective_position(10, (10984, 3744, -24));

wait(1);

	westspawn1 = getentarray("westaxis1","targetname");
	level thread maps\_spawner::spawnerflood_spawn(westspawn1);
	for(i=0;i<westspawn1.size;i++)
	{
	if(isdefined(westspawn1[i]))
		{
			westspawn1[i] dospawn();
		}
	}

wait(10);

level.macgregor playsound("breakout_mcg_jerriesincoming");

wait(15);

level.macgregor playsound("k5tok6");

wait(5);

	southspawn1 = getentarray("southaxis1","targetname");
	level thread maps\_spawner::spawnerflood_spawn(southspawn1);
	for(i=0;i<southspawn1.size;i++)
	{
	if(isdefined(southspawn1[i]))
		{
			southspawn1[i] dospawn();
		}
	}

level.macgregor playsound("d6comein");

wait(5);

level.price.pacifist = true;
level.price.ignoreme = true;
	level.price setBattleChatter(false);

level.macgregor playsound("repeatrequest");

wait(5);

stop23trig = getent("stop23", "targetname");
stop23trig triggeron();

wait(2);

	eastspawn2 = getentarray("waveaxis2","targetname");
	level thread maps\_spawner::spawnerflood_spawn(eastspawn2);
	for(i=0;i<eastspawn2.size;i++)
	{
	if(isdefined(eastspawn2[i]))
		{
			eastspawn2[i] dospawn();
		}
	}

wait(2);

//level.price playsound("matmata_pri_morejerries");
	level.price anim_single_solo(level.price, "matmata_pri_morejerries");

	objective_position(10, (11864, 3540, -32));

wait(3);

level.macgregor playsound("matmata_mcg_bloodytrapped");

wait(1);

level.price.pacifist = false;
level.price.ignoreme = false;
	level.price setBattleChatter(true);

wait(20);

tankchurch1 = getent("chwallbang1", "targetname");

	playfx (level._effect["barrelExp"], tankchurch1.origin + (0, 0, 0));
	tankchurch1 playsound("building_explosion3");
	earthquake(0.4, 3, tankchurch1.origin, 4096);

//setblur (8, 0.5);

wait(0.5);

	playfx (level._effect["exp_pack_doorbreach"], tankchurch1.origin + (0, 0, 0));

//setblur (0, 1);

finwall1 = getentarray ("churchhole1", "targetname");
		for (i=0;i<finwall1.size;i++)
		{
			if(isdefined(finwall1[i]))
			{
				finwall1[i] movez(-1500, 0.5);
//				finwall1[i] delete();
								
			}
		}

wait(1);

northsound playsound("cross_tigertank");

wait(3);

level.macgregor playsound("beltot_mcg_bloodyhell");

autosave(14);

wait(3);

tankchurch3 = getent("chwallbang2", "targetname");

playfx (level._effect["tank_explosion_libya"], tankchurch3.origin + (0, 0, 0));
tankchurch3 playsound("building_explosion2");
earthquake(0.5, 3, tankchurch3.origin, 4096);

//setblur (8, 0.5);

wait(0.5);

//setblur (0, 1);

finwall2 = getentarray ("churchhole2", "targetname");
		for (i=0;i<finwall2.size;i++)
		{
			if(isdefined(finwall2[i]))
			{
				finwall2[i] movez(-1500, 0.5);
				finwall2[i] connectpaths();
							
			}
		}

newwindow = getent("churchhole2a", "targetname");
newwindow show();

wait(2);

	eastspawn3 = getentarray("waveaxis3","targetname");
	level thread maps\_spawner::spawnerflood_spawn(eastspawn3);
	for(i=0;i<eastspawn3.size;i++)
	{
 	if(isdefined(eastspawn3[i]))
		{
			eastspawn3[i] dospawn();
		}
	}

tankchurch4 = getent("chwallbang4", "targetname");

playfx (level._effect["tank_explosion_libya"], tankchurch4.origin + (0, 0, 0));
tankchurch4 playsound("building_explosion2");
earthquake(0.5, 3, tankchurch4.origin, 4096);

//setblur (8, 0.5);

wait(0.5);

//setblur (0, 2);

finwall3 = getentarray ("churchtankhole", "targetname");
		for (i=0;i<finwall3.size;i++)
		{
			if(isdefined(finwall3[i]))
			{
				finwall3[i] movez(-1500, 0.1);
				finwall3[i] connectpaths();
							
			}
		}

wait(0.2);

	playfx (level._effect["drifting"], tankchurch4.origin + (0, 0, 0));

tanky2 = getent("mybigtank2", "targetname");
aVehicle = maps\_vehicle::scripted_spawn(2);
tanky2 = aVehicle[0];
tanky2.pos_id = 0;

level thread maps\_vehicle::gopath(tanky2);

eastsound playsound("breakout_leftflank_warning");

wait(1);

otherwin3 = getent("otherwindow3", "targetname");

playfx (level._effect["tank_explosion_libya"], otherwin3.origin + (0, 0, 0));
otherwin3 playsound("building_explosion2");
earthquake(0.5, 3, otherwin3.origin, 4096);

wait(0.5);

otherw = getentarray ("otherwindow", "targetname");
		for (i=0;i<otherw.size;i++)
		{
			if(isdefined(otherw[i]))
			{
				otherw[i] movez(-1500, 0.5);
				otherw[i] connectpaths();
							
			}
		}

otherwin2 = getent("otherwindow2", "targetname");
otherwin2 show();

wait(3);

westsound playsound("breakout_bs4_antitankweapon");

wait(4);

northsound playsound("cross_bs2_shouldrun");

wait(2);

level.macgregor playsound("toujaneride_macgregor_stayandfight");

wait(3);

westsound playsound("cross_counterattack_warning");

wait(3);

level.macgregor playsound("d6comein");

wait(6);

level.macgregor playsound("mcg_arty_firemissiontrp");

wait(5);

radiosound playsound("eldaba_hqr_broadsword");

wait(8);

level.price.pacifist = true;
level.price.ignoreme = true;
	level.price setBattleChatter(false);

//start spitfires

roofblast1 = getent("roof1", "targetname");
roofsound2 = getent("roofnoise2", "targetname");
roofsound3 = getent("roofnoise3", "targetname");

myspit4 = getent("spit4", "targetname");
myspit4 show();
myspit4end = getent("spit4end", "targetname");
myspit4 moveto(myspit4end.origin, 3.5);

wait(1);

roofblast1 playsound("p51_mustang_flyby");

wait(1);

myspit5 = getent("spit5", "targetname");
myspit5 show();
myspit5end = getent("spit5end", "targetname");
myspit5 moveto(myspit5end.origin, 3.5);

wait(1);

roofsound3 playsound("p51_mustang_flyby");

wait(0.5);

myspit4 hide();

wait(2);

myspit5 hide();

wait(1);

myspit6 = getent("spit6", "targetname");
myspit6 show();
myspit6end = getent("spit6end", "targetname");
myspit6 moveto(myspit6end.origin, 3.5);

wait(1);

roofsound2 playsound("p51_mustang_flyby");

wait(1);

myspit7 = getent("spit7", "targetname");
myspit7 show();
myspit7end = getent("spit7end", "targetname");
myspit5 moveto(myspit7end.origin, 3.5);

wait(1);

roofblast1 playsound("p51_mustang_flyby");

wait(0.5);

myspit6 hide();

wait(2);

myspit7 hide();

wait(2);

myspit8 = getent("spit8", "targetname");
myspit8 show();
myspit8end = getent("spit8end", "targetname");
myspit8 moveto(myspit8end.origin, 3.5);

wait(1);

roofsound3 playsound("p51_mustang_flyby");

wait(1);

//tank destroyed

playfx (level._effect["tank_explosion_libya"], tankchurch4.origin + (0, 0, 0));
tankchurch4 playsound("building_explosion2");
radiusdamage(tankchurch4.origin, 512, 2000, 1500);
earthquake(0.5, 3, tankchurch4.origin, 4096);

wait(1.5);

	maps\_fx::loopfx("higgens_fire", (11416, 4736, -56), 1, (11416, 4736, 56), undefined, undefined, 40);

myspit8 hide();

wait(1.5);

//level.price playsound("cross_pri_godbless");
	level.price anim_single_solo(level.price, "god_bless");

	battlechatterOff ("allies");

wait(4);

if(getCvarInt("b2f_music") != 0)
	musicPlay("mypegasus");

stop24trig = getent("stop24", "targetname");
stop24trig triggeron();

wait(1);

eastsound playsound("matmata_bs4_arrived");

wait(2);

	britsarehere = getentarray("relief","targetname");
	level thread maps\_spawner::spawnerflood_spawn(britsarehere);
	for(i=0;i<britsarehere.size;i++)
	{
  	if(isdefined(britsarehere[i]))
		{
			britsarehere[i] dospawn();
		}
	}

wait(3);

//level.price playsound("decoytown_pri_reinforcementseast");
	level.price anim_single_solo(level.price, "decoytown_pri_reinforcementseast");

wait(25);

	objective_state(10, "done");

stop25trig = getent("stop25", "targetname");
stop25trig triggeron();

wait(4);

	iprintlnbold (&"EASTYORKS_VICTORY");


//they think it's all over - it is now

wait(8);

maps\_endmission::nextmission();	// zzz_b2f_weapon_fix: was missionSuccess("beltot"), which never marked this level complete and looped Caen


}

backoftank()
{

backtanktrig = getent("backtank1", "targetname");
backtanktrig waittill("trigger");

level.price.pacifist = false;
level.macgregor.pacifist = false;

}

churchmenhere()
{

//just a test to make sure the church defenders have spawned - throw in an efx too

churchchecktrig = getent("churchcheck", "targetname");
churchchecktrig waittill("trigger");

finfx5 = getent("finalefx5", "targetname");

	playfx (level._effect["eldaba_tower_explosion"], finfx5.origin + (0, 0, 0));
	finfx5 playsound("artillery_explosion");
	earthquake(0.2, 2, finfx5.origin, 1024);

}

backoftank2()
{

backtank2trig = getent("backtank2", "targetname");
backtank2trig waittill("trigger");

priceextra1 = getnode("pextra1", "targetname");
level.price setgoalnode(priceextra1);

macextra1 = getnode("mextra1", "targetname");
level.macgregor setgoalnode(macextra1);

}

finalefxloop()
{

lastfxtrig = getent("lastfx", "targetname");
lastfxtrig waittill("trigger");


finfx1 = getent("finalefx1", "targetname");
finfx2 = getent("finalefx2", "targetname");
finfx3 = getent("finalefx3", "targetname");
finfx4 = getent("finalefx4", "targetname");
finfx5 = getent("finalefx5", "targetname");
finfx6 = getent("finalefx6", "targetname");

	playfx (level._effect["artilleryExp_duhoc_clifftop"], finfx1.origin + (0, 0, 0));
	finfx1 playsound("artillery_explosion");
	earthquake(0.2, 2, finfx1.origin, 3072);

wait(2);

finfx4 playsound("artillery_incoming");

wait(4);

finfx6 playsound("artillery_incoming");

wait(3);

finfx3 playsound("artillery_incoming");

wait(4);

finfx2 playsound("artillery_incoming");

wait(2);

finfx4 playsound("distant_artillery_barrage3");

wait(3);

	playfx (level._effect["artilleryExp_duhoc_clifftop"], finfx5.origin + (0, 0, 0));
	finfx5 playsound("artillery_explosion");
	earthquake(0.2, 2, finfx5.origin, 3072);

wait(4);

finfx2 playsound("artillery_incoming");

wait(5);

finfx5 playsound("artillery_fire");

wait(3);

finfx5 playsound("artillery_fire");

wait(3);

finfx4 playsound("distant_artillery_barrage2");

wait(2);

finfx2 playsound("artillery_incoming");

wait(3);

finfx2 playsound("artillery_fire");

wait(8);

finfx1 playsound("artillery_fire");

wait(4);

	playfx (level._effect["artilleryExp_duhoc_clifftop"], finfx3.origin + (0, 0, 0));
	finfx3 playsound("artillery_explosion");
	earthquake(0.2, 2, finfx3.origin, 3072);

wait(5);

finfx2 playsound("artillery_incoming");

wait(7);

finfx1 playsound("distant_artillery_barrage1");

wait(7);

finfx5 playsound("artillery_fire");

wait(5);

finfx6 playsound("artillery_incoming");

wait(9);

	playfx (level._effect["artilleryExp_duhoc_clifftop"], finfx6.origin + (0, 0, 0));
	finfx6 playsound("artillery_explosion");
	earthquake(0.2, 2, finfx6.origin, 3072);

wait(5);

finfx5 playsound("artillery_fire");

wait(3);

finfx1 playsound("artillery_fire");

wait(6);

finfx6 playsound("artillery_incoming");

wait(7);

finfx3 playsound("artillery_fire");

wait(8);

	playfx (level._effect["artilleryExp_duhoc_clifftop"], finfx2.origin + (0, 0, 0));
	finfx2 playsound("artillery_explosion");
	earthquake(0.2, 2, finfx2.origin, 3072);

wait(6);

finfx4 playsound("artillery_fire");

wait(7);

finfx3 playsound("artillery_fire");

wait(7);

finfx2 playsound("artillery_incoming");

wait(9);

	playfx (level._effect["artilleryExp_duhoc_clifftop"], finfx4.origin + (0, 0, 0));
	finfx4 playsound("artillery_explosion");
	earthquake(0.2, 2, finfx4.origin, 3072);

wait(4);

finfx5 playsound("artillery_fire");

wait(5);

finfx4 playsound("artillery_incoming");

wait(6);

finfx6 playsound("artillery_fire");

wait(4);

	playfx (level._effect["artilleryExp_duhoc_clifftop"], finfx3.origin + (0, 0, 0));
	finfx3 playsound("artillery_explosion");
	earthquake(0.2, 2, finfx3.origin, 3072);

wait(6);

finfx4 playsound("artillery_incoming");

wait(2);

	playfx (level._effect["artilleryExp_duhoc_clifftop"], finfx2.origin + (0, 0, 0));
	finfx2 playsound("artillery_explosion");
	earthquake(0.2, 2, finfx2.origin, 3072);

}

southerndoor()
{

southdoortrig = getent("southdoor1", "targetname");
southdoortrig waittill("trigger");

chdoorbang1 = getent("churchdoora", "targetname");
	playfx (level._effect["exp_pack_doorbreach"], chdoorbang1.origin + (0, 0, 0));
	chdoorbang1 playsound("explo_metalgate");
	earthquake(0.3, 3, level.player.origin, 1024);
radiusdamage(chdoorbang1.origin, 128, 50, 10);

wait(0.4);

churchdoorhole = getent("chdoor2", "targetname");
churchdoorhole delete();

}
