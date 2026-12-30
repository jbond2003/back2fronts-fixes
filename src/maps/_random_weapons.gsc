// _random_weapons.gsc
// ===================
//
// Back2Fronts random weapons script
// ---------------------------------
// Weapon randomization for primary, secondary, explosive and smoke loadout

getaweapon_ru(russian_guns)								// Random Russian primary weapon
{
	switch (randomint(10))
	{
	case 0:
		level.player giveWeapon("mosin_nagant");
		level.player switchToWeapon("mosin_nagant");
		break;
	case 1:
		level.player giveWeapon("svt40");
		level.player switchToWeapon("svt40");
		break;
	case 2:
		level.player giveWeapon("mosin_nagant_sniper");
		level.player switchToWeapon("mosin_nagant_sniper");
		break;
	case 3:
		level.player giveWeapon("svt40sc");
		level.player switchToWeapon("svt40sc");
		break;
	case 4:
		level.player giveWeapon("ppsh");
		level.player switchToWeapon("ppsh");
		break;
	case 5:
		level.player giveWeapon("ppshlate");
		level.player switchToWeapon("ppshlate");
		break;
	case 6:
		level.player giveWeapon("pps42");
		level.player switchToWeapon("pps42");
		break;
	case 7:
		level.player giveWeapon("pps43");
		level.player switchToWeapon("pps43");
		break;
	case 8:
		level.player giveWeapon("avt40");
		level.player switchToWeapon("avt40");
		break;
	case 9:
		level.player giveWeapon("dp28port");
		level.player switchToWeapon("dp28port");
		break;
	}
}

getaweapon_br(brit_guns)								// Random British primary weapon
{
	switch (randomint(9))
	{
	case 0:
		level.player giveWeapon("enfield");
		level.player switchToWeapon("enfield");
		break;
	case 1:
		level.player giveWeapon("enfield_scope");
		level.player switchToWeapon("enfield_scope");
		break;
	case 2:
		level.player giveWeapon("thompson_early");
		level.player switchToWeapon("thompson_early");
		break;
	case 3:
		level.player giveWeapon("thompson");
		level.player switchToWeapon("thompson");
		break;
	case 4:
		level.player giveWeapon("sten");
		level.player switchToWeapon("sten");
		break;
	case 5:
		if (getcvar("b2f_silenced") == "1")		// zzz_b2f_weapon_fix: silenced weapons only when switched on
		{
			level.player giveWeapon("stensd");
			level.player switchToWeapon("stensd");
		}
		else
		{
			level.player giveWeapon("sten");
			level.player switchToWeapon("sten");
		}
		break;
	case 6:
		level.player giveWeapon("stenlate");
		level.player switchToWeapon("stenlate");
		break;
	case 7:
		if (getcvar("b2f_silenced") == "1")		// zzz_b2f_weapon_fix: silenced weapons only when switched on
		{
			level.player giveWeapon("delisle");
			level.player switchToWeapon("delisle");
		}
		else
		{
			level.player giveWeapon("enfield");
			level.player switchToWeapon("enfield");
		}
		break;
	case 8:
		level.player giveWeapon("bren");
		level.player switchToWeapon("bren");
		break;
	}
}

getaweapon_us(american_guns)								// Random American primary weapon
{
	switch (randomint(14))
	{
	case 0:
		level.player giveWeapon("springfieldnsc");
		level.player switchToWeapon("springfieldnsc");
		break;
	case 1:
		level.player giveWeapon("springfieldlatensc");
		level.player switchToWeapon("springfieldlatensc");
		break;
	case 2:
		level.player giveWeapon("m1garand");
		level.player switchToWeapon("m1garand");
		break;
	case 3:
		level.player giveWeapon("springfield");
		level.player switchToWeapon("springfield");
		break;
	case 4:
		level.player giveWeapon("springfieldlate");
		level.player switchToWeapon("springfieldlate");
		break;
	case 5:
		level.player giveWeapon("m1garandsc");
		level.player switchToWeapon("m1garandsc");
		break;
	case 6:
		level.player giveWeapon("thompson");
		level.player switchToWeapon("thompson");
		break;
	case 7:
		level.player giveWeapon("thompson_latewar");
		level.player switchToWeapon("thompson_latewar");
		break;
	case 8:
		level.player giveWeapon("greasegun");
		level.player switchToWeapon("greasegun");
		break;
	case 9:
		level.player giveWeapon("m1carbine");
		level.player switchToWeapon("m1carbine");
		break;
	case 10:
		level.player giveWeapon("m2carbine");
		level.player switchToWeapon("m2carbine");
		break;
	case 11:
		level.player giveWeapon("barearly");
		level.player switchToWeapon("barearly");
		break;
	case 12:
		level.player giveWeapon("bar");
		level.player switchToWeapon("bar");
		break;
	case 13:
		level.player giveWeapon("30calport");
		level.player switchToWeapon("30calport");
		break;
	}
}

getaweapon_de(german_guns)								// Random German primary weapon
{
	switch (randomint(14))
	{
	case 0:
		level.player giveWeapon("kar98k");
		level.player switchToWeapon("kar98k");
		break;
	case 1:
		level.player giveWeapon("g41");
		level.player switchToWeapon("g41");
		break;
	case 2:
		level.player giveWeapon("g43");
		level.player switchToWeapon("g43");
		break;
	case 3:
		level.player giveWeapon("kar98k_scoped");
		level.player switchToWeapon("kar98k_scoped");
		break;
	case 4:
		level.player giveWeapon("kar98k_sniper");
		level.player switchToWeapon("kar98k_sniper");
		break;
	case 5:
		level.player giveWeapon("g43_sniper");
		level.player switchToWeapon("g43_sniper");
		break;
	case 6:
		level.player giveWeapon("mp38");
		level.player switchToWeapon("mp38");
		break;
	case 7:
		level.player giveWeapon("mp40");
		level.player switchToWeapon("mp40");
		break;
	case 8:
		level.player giveWeapon("mp41");
		level.player switchToWeapon("mp41");
		break;
	case 9:
		level.player giveWeapon("mp44");
		level.player switchToWeapon("mp44");
		break;
	case 10:
		level.player giveWeapon("fg42earlynsc");
		level.player switchToWeapon("fg42earlynsc");
		break;
	case 11:
		level.player giveWeapon("fg42nsc");
		level.player switchToWeapon("fg42nsc");
		break;
	case 12:
		level.player giveWeapon("mg34port");
		level.player switchToWeapon("mg34port");
		break;
	case 13:
		level.player giveWeapon("mg42port");
		level.player switchToWeapon("mg42port");
		break;
	}
}

getasidearm_ru(russian_secs)								// Random Russian secondary weapon
{
	switch (randomint(4))
	{
	case 0:
		level.player giveWeapon("nagant");
		break;
	case 1:
		level.player giveWeapon("tt30");
		break;
	case 2:
		level.player giveWeapon("ptrs41");
		break;
	case 3:
		level.player giveWeapon("panzerfaust");
		break;
	}
}

getasidearm_br(brit_secs)								// Random British secondary weapon
{	
	switch (randomint(4))
	{
	case 0:
		level.player giveWeapon("webley");
		break;
	case 1:
		level.player giveWeapon("hp1935");
		break;
	case 2:
		level.player giveWeapon("bazooka");
		break;
	case 3:
		level.player giveWeapon("m1a1bazooka");
		break;
	}
}

getasidearm_us(american_secs)								// Random American secondary weapon
{	
	switch (randomint(4))
	{
	case 0:
		level.player giveWeapon("sw1917");
		break;
	case 1:
		level.player giveWeapon("colt");
		break;
	case 2:
		level.player giveWeapon("m1a1bazooka");
		break;
	case 3:
		level.player giveWeapon("m9bazooka");
		break;
	}
}

getasidearm_de(german_secs)								// Random German secondary weapon
{	
	switch (randomint(4))
	{
	case 0:
		level.player giveWeapon("luger");
		break;
	case 1:
		level.player giveWeapon("p38");
		break;
	case 2:
		level.player giveWeapon("panzerfaust");
		break;
	case 3:
		level.player giveWeapon("ofenrohrschck");
		break;
	}
}

getanade_ru(russian_nades)								// Random Russian explosive
{
	switch (randomint(4))
	{
	case 0:
		level.player giveWeapon("rgd-33russianfrag");
		level.player switchToOffhand("rgd-33russianfrag");
		break;
	case 1:
		level.player giveWeapon("rgd-33russianatck");
		level.player switchToOffhand("rgd-33russianatck");
		break;
	case 2:
		level.player giveWeapon("molotovcoctail");
		level.player switchToOffhand("molotovcoctail");
		break;
	case 3:
		level.player giveWeapon("f1_russiangrenade");
		level.player switchToOffhand("f1_russiangrenade");
		break;
	}
}

getanade_br(brit_nades)									// Random British explosive
{
	switch (randomint(3))
	{
	case 0:
		level.player giveWeapon("mk1britishfrag");
		level.player switchToOffhand("mk1britishfrag");
		break;
	case 1:
		level.player giveWeapon("no69britishatk");
		level.player switchToOffhand("no69britishatk");
		break;
	case 2:
		level.player giveWeapon("gammon_grenade");
		level.player switchToOffhand("gammon_grenade");
		break;
	}
}

getanade_us(american_nades)								// Random American explosive
{
	switch (randomint(3))
	{
	case 0:
		level.player giveWeapon("fraggrenade");
		level.player switchToOffhand("fraggrenade");
		break;
	case 1:
		level.player giveWeapon("m14thermite");
		level.player switchToOffhand("m14thermite");
		break;
	case 2:
		level.player giveWeapon("satchel");
		level.player switchToOffhand("satchel");
		break;
	}
}

getanade_de(german_nades)								// Random German explosive
{
	switch (randomint(4))
	{
	case 0:
		level.player giveWeapon("stielfraggranate");
		level.player switchToOffhand("stielfraggranate");
		break;
	case 1:
		level.player giveWeapon("stielhandgranate");
		level.player switchToOffhand("stielhandgranate");
		break;
	case 2:
		level.player giveWeapon("eihandgranate_39");
		level.player switchToOffhand("eihandgranate_39");
		break;
	case 3:
		level.player giveWeapon("stielhandladungs");
		level.player switchToOffhand("stielhandladungs");
		break;
	}
}

getasmoke_ru(russian_smokes)								// Random Russian special
{
	switch (randomint(4))
	{
	case 0:
		level.player giveWeapon("smoke_grenade_russian");
		break;
	case 1:
		level.player giveWeapon("m18_gcol_smoke_grenade");
		break;
	case 2:
		level.player giveWeapon("m18_rcol_smoke_grenade");
		break;
	case 3:
		level.player giveWeapon("m18_ycol_smoke_grenade");
		break;
	}
}

getasmoke_br(brit_smokes)								// Random British special
{
	switch (randomint(4))
	{
	case 0:
		level.player giveWeapon("smoke_grenade_british");
		break;
	case 1:
		level.player giveWeapon("m18_gcol_smoke_grenade");
		break;
	case 2:
		level.player giveWeapon("m18_rcol_smoke_grenade");
		break;
	case 3:
		level.player giveWeapon("m18_ycol_smoke_grenade");
		break;
	}
}

getasmoke_us(american_smokes)								// Random American special
{
	switch (randomint(4))
	{
	case 0:
		level.player giveWeapon("smoke_grenade_american");
		break;
	case 1:
		level.player giveWeapon("m18_gcol_smoke_grenade");
		break;
	case 2:
		level.player giveWeapon("m18_rcol_smoke_grenade");
		break;
	case 3:
		level.player giveWeapon("m18_ycol_smoke_grenade");
		break;
	}
}

getasmoke_de(german_smokes)								// Random German special
{
	switch (randomint(2))
	{
	case 0:
		level.player giveWeapon("smoke_grenade_german");
		break;
	case 1:
		level.player giveWeapon("nebelkerzgranate");
		break;
	}
}
