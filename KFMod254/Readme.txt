KFMod 2.54 - Killing Floor for Unreal Tournament 2004
Build of 2026-12-28


WHAT YOU NEED

- Unreal Tournament 2004 with the Editor's Choice Edition bonus content. The Steam version and
  the Editor's Choice and DVD editions all have it.
- Patch 3369, or the OldUnreal community patch.


INSTALLING AND UPDATING

Download Update.KFMod254.bat from https://github.com/yoyobatty/KFMod254/releases/latest and
double-click it. It finds your UT2004 folder by itself, makes the KFMod254 folder next to
UT2004's own System folder and downloads the mod into it. For example:

    C:\UT2004\KFMod254\

To update, double-click Update KFMod254.bat in the KFMod254 folder. It downloads only the
files that changed. On Linux, run "bash update.sh" in the KFMod254 folder.

Do not move anything out of the KFMod254 folder.


PLAYING

Run "Play KF.bat" in the KFMod254 folder.

Game types:
- Killing Floor: survive the waves with your squad and buy gear from the trader between them.
- Endless Killing Floor: waves without end, with holdout rounds, power-ups and glory kills. The
  trader is always open.
- Zombies: rounds with points, barricades, wall weapons, perk machines and a weapon crate.
  Play it on KF-ManorZombies.
- Story: the KFS-CrashSP story map.
- Team VS KF: two halves, with the teams swapping between survivors and specimens. The higher
  squad score wins.

Maps: KF-BioticsLab, KF-Manor, KF-Offices, KF-WestLondon, KF-ManorZombies and KFS-CrashSP.


GRAPHICS OPTIONS

Settings > Display has five Killing Floor options: Bloom, Hit Blur, Vivid Colours, Shadowed
Flashlight and Muzzle Flash Light. They need the Direct3D renderer (Direct3D 9, or Direct3D 8
on the original 3369 patch). With OpenGL they turn themselves off and the game looks as it
always has.

Settings > Game has the Gore Level: Extreme, Normal, Reduced or None.


RUNNING A SERVER

KFServer.bat in the KFMod254 folder starts a dedicated server on KF-Offices with five bots.
Change the map name in it to start on another map.

To add bots as an administrator:

1. Start the game once, then open KFMod254.ini in the KFMod254\System folder.
2. In the [Engine.GameReplicationInfo] section, set the server name and AdminName.
3. In the [UWeb.WebServer] section, set bEnabled to True.
4. In the [Engine.AccessControl] section, set AdminPassword.
5. Save the file and start the server.

In the game, open the console with ~ and type:  AdminLogin YourAdminName YourPassword
The bot controls in the lobby then become available, and so does the admin panel: press J (Admin
Panel in the controls menu) or the Admin panel button in the Esc menu. The host of a solo or
listen game has it too. Everything done with it is said in chat to everyone.

Server rules: prices, the trader, the starting kit, banned guns, specimen health and speed, wave
size, the boss, rewards, elite specimens, wave modifiers and more. Set them on the rules page (the
Server rules row of the host or solo menu's Game Rules tab, with View Advanced Options ticked), in
web admin, or on the server's command line, for
example  KF-BioticsLab?Game=KFMod.KFGameType?KillCashScale=2?BannedWeapons=LAW . ServerRules.txt
lists every setting. With nothing set the game plays as before.


WHAT'S NEW IN THIS BUILD

- Zeds keep moving their legs when they claw, scream or flinch on the move. The Siren and the Clot used to walk on the spot or freeze from the waist down.
- When someone else shoots a Winchester, the flash, smoke and tracers come out of the end of the barrel. They started halfway down it.
- The floor doesn't turn pink anymore under lots of bile or blood.
- The Infected Soldier isn't a statue anymore on maps that have him, like KF-Horztal. He walks, raises his gun to shoot about every 1.2 seconds and claws you up close. Before this he just slid around and never attacked.
- Fog looks right inside shock waves now. On foggy maps like KF-Manor the trees and buildings behind a blast went dark and clear for a moment.
- The BFG's lens and the axe's cut aren't too pale on foggy maps anymore.
- The words on the Railgun's and the Welder's screen are right on OpenGL now, AntiDrv included. They had the wrong colours and sat in the wrong spot, the Railgun's were on top of its charge bars.
- Shock waves, the BFG's lens and the axe's cut don't stretch what's behind them anymore on AntiDrv.

Earlier in 2026-12-26's build:
- The Patriarch doesn't stop for a moment anymore when he double jumps on his way to heal. The claw swing from the last test build did that, now he keeps running while he swings.
- The Patriarch swings his claw when he knocks a prop out of his way and when he double jumps. He had no animation for either before. The swing can hit you if you're close.
- Props lying in a big pile don't jump around anymore when you play online. They kept rising out of the pile and getting put back every few seconds, and it never stopped.
- The Railgun has new effects to go with its new model. A shot is a white flash that turns teal, with rings and two coils opening up around it and sparks left hanging in the air. You can see it from your own eyes now, the old one barely showed.
- Its coils glow with the charge. Shooting drains the glow and slows the rotors down, then it all builds back up. The glow gets dimmer while you aim.
- Zeds light up where the slug goes through them. Walls get molten sparks and a red hot hole that cools down into a burn mark.
- Other players don't see the Railgun throw out a shell casing anymore. Damage and fire rate are the same.
- Bricks and props about that size don't go weightless anymore when you blow them up. In a big pile of bricks, more than half of them could lose their gravity. That came from the wall fix in the 2026-12-24 build.

Earlier in 2026-12-25's build:
- The Railgun has its own model and animations now. It used to be a Bullpup with different colours. The two rotors on it spin, and the screen on the side counts your slugs and fills up while it charges.
- The Railgun does the same damage at the same speed as before. Reloading with a slug still in it takes about a quarter of a second longer.
- Left handed guns work now. The whole gun is mirrored, with the aiming, the reloads, the shell casings and the melee swings. Before this the right hand gun just got shoved over to the left. Pick your side in Settings > Player > Weapon Hand.
- With Weapon Hand on Hidden, the fish doesn't float in front of you anymore, and the flamethrower and Twin Lasers fire from in front of you.
- Bloom doesn't turn bright maps white anymore. KF-Baldi was the worst, you couldn't even see the bricks on the walls. The glow backs off now when a lot of the screen is bright.
- Lamps, signs and windows on dark maps still glow. Really big bright windows glow a bit less than before.

Earlier in 2026-12-24's build:
- Props don't go through walls and floors anymore. Shoot, kick or blow up a crate or a barrel and it stays in the room. It works for props squeezed under a bench too.
- Some light props don't fly as far as they used to. The extra distance came from the same bug, they were jumping way over their top speed.
- Vehicles and the plain UT2004 physics props on some maps can still go through.

Earlier in 2026-12-23's build:
- Other players see your AK-47 the right way up. It was upside down, backwards and half size in your hands.
- Your hands don't turn into UT2004's plain default texture anymore. You got that with the fists, the concussion grenade, Dual Handcannons, Twin Lasers, Event Horizon and Hive Darts, and with upgraded pistols and machine pistols.
- The Field Medic does 25% more damage with Machine Pistols and reloads them 25% faster.
- Quick melee (V) works in every mode now, not just Zombies. It's a knife stab with any gun in your hands.
- Mark a zed, an item or a spot for your team with Z. Everyone on your team sees it for 5 seconds with your name and how far it is.
- Lock your guns with L. Nobody can take what you drop while it's on, and you can't take anyone else's either.
- Everyone on the team sees when someone picks up another player's gun, and what it's worth.
- If your game crashes or you drop out during a wave, come back before it ends and you get your health, armour, guns and ammo back where you left. It doesn't work if you were dead or down, or in Versus.
- Settings > Game has Switch To New Guns. Untick it and a gun you buy or pick up stays out of your hands.
- If you already use Z or L for something else, yours stays. Set the new ones in Settings > Input > Configure Controls, at the bottom under Killing Floor.
- An admin revive with gear gives an upgraded gun all of its ammo back.
- A lot of these come from ScrN Balance by PooSH, who did them first for the retail game. Thanks!

Earlier in 2026-12-22's build:
- The Bullpup and Winchester play their idle animation while you aim. The sway is small, you'll mostly see it on the Bullpup.
- Vote page: Esc, Vote. Pick the next map, the next match's rules and the next difficulty, and see who voted for what. It works during a match and at the end of one.
- You can change the difficulty of the match you're in too. More than half of the players have to want it, and it changes when the next wave starts.
- End trader time early: press N in the break, or Esc, End trader time. Once more than half of the living players want it the trader closes in 10 seconds. Playing alone it's 6 seconds.
- Server owners can turn each vote off in the server rules (Voting).
- The voice menu plays Killing Floor voices for everyone. It used UT2004's menu and voices before.
- The number keys take out your strongest gun first, then the next one down, like KF1. 5 is still the Syringe, then the Welder.
- Sights stay in the middle while you walk and aim. Shots kick and shake the view less when you're zoomed in.
- The crossbow kicks half as hard, and walking doesn't shake the view on every shot anymore. Same for the upgraded one.
- The Bullpup zooms in 2.2x now, not 4.6x.
- Your gun doesn't disappear anymore when you sell it, or when you switch guns during a quick heal or grenade throw.
- The view doesn't get stuck crooked anymore after a grenade throw or a Siren dying in the middle of her scream.
- Spectating bots is smooth, the view used to shake.
- An upgraded gun on the floor shows its upgrade and tells you its name when you pick it up. It keeps its special ammo too.
- Picking up a Python while you hold a Handcannon doesn't turn both into Dual Handcannons.
- The AK-47 and Python models are cleaned up. On the floor they have the right model and size, and pulse red like the other guns.
- Maps and files you get from a host while joining download a lot faster. UT2004 limits that to 10 or 20 KB a second out of the box. Update KFMod254.bat raises the limit for you, and the host needs the update too.
- The LAN tab keeps servers in the list. They used to blink in and out. Servers you joined by IP over Hamachi or another VPN show up there too.
- Play KF.bat starts the 64-bit game if you have our engine patch for UT2004. Without it, it starts the normal one like before.

Earlier in 2026-12-21's build:
- Zeds soaked in flamethrower fuel don't melt anymore. Fire is meant to hurt them 1.6x, but that stacked up again every second. The same went for burning a frozen zed.
- Scrakes keep their difficulty damage after the first saw attack.
- Doors weld at full speed again a second after a zed's last hit. One hit used to halve it for the rest of the match.
- Ammo boxes don't come back while a player or bot can see the spot, same as weapons.
- Stalkers stop glowing red once the Commando is far enough away, or their head is off.
- Regeneration works right away when you turn it on in the middle of a match.
- The left machine pistol shoots straight now. Its shots started off to one side.
- The +cash popup fades out.
- Killing the Clot that's holding you lets you go, unless another one has you too.
- Start waves past the last wave work now. In a normal match, starting on 12 won it for you on the spot, and 13 or later went on forever with no boss. The start wave now stops at the boss wave, or the last wave with the boss off.
- Endless and Zombies show the server's rules when the match starts.
- Endless and Zombies use the bots you picked in the lobby.
- Filling up on ammo without enough cash only takes what the rounds cost. One LAW rocket used to take all your cash.
- The damage splash on your screen shows for small hits too, and stays longer for big ones.
- Dead players' bodies are cleared off dedicated servers after 1 second, not 5.

Earlier in 2026-12-20's build:
- Zeds get through teleporter hubs too, on maps like KF-LaCasa-NoKidYa, KF-BlkOpsRez and KF-Mahloeeh-OldTunnel. Before, they could walk at the far teleporter forever or go round and round teleporters that share a name.
- Zeds no longer pile up at teleporters on maps that chain them, like KF-Chronic. One that landed on a teleporter never went through to the next one and blocked the spot for everyone after it.
- The lobby has a View Map button, like ScrN's. It hides the lobby so you can fly round the map before the game starts. Press Esc to get the lobby back.
- Bots take the lift with you now. They walk in behind you, leave you the button, and get out of your way on the other floor. If one misses it, he calls the lift back and comes after you.
- Fixed lifts on older maps where a button left its floor with the lift, so you couldn't call it back (KF-Mall, KF-Net, KF-THS25 and more). KF-TheHive251's lift took 50 seconds one way, now it's under 3.
- Specimens don't get stuck at the closed lift doors on KF-Offices anymore. Stand around in a parked lift for more than 5 seconds and they look for another way.
- Bots find their way around KF-Mall, KF-Mall2 and KF-TheHive251 again. They thought nearly every path on those maps was shut.
- The flashlight with shadows, muzzle flash light, bloom, hit blur and burning walls work on Direct3D 11 and AntiDrv with OldUnreal's 3374 patch. They were off or looked wrong there.

Earlier in 2026-12-19's build:
- Grass, trees, wire fences, ferns and lamps with glass light up in your flashlight now. They used to stay black in the beam on most maps.
- Windows, tanks, lava and dirty water don't turn into a solid white or green sheet anymore when you shine on them (KF-Net, KF-Horztal, KF-Heresy and KF-ResidentEvilRevised had it). Lava and tanks did it under other players' flashlights and on Direct3D 11 too, that's fixed as well.
- No more rainbow stripes in the beam over see-through water, and the camera monitors in KF-TheHive251 stopped flashing while your light is on.
- Turning on the flashlight could crash the game on KF-BikiniBottoM, KF-Departed, KF-Camping-v3 and a few other maps. That's fixed.
- Explosions and fire fade out where they meet the floor or a wall. They used to stop at a hard straight line. It's on by default, and the check box is Soft Explosions and Fire in Settings > Display if you want it off. It costs a little frame rate while something is burning or blowing up.
- It needs Direct3D 9, or Direct3D 11 on OldUnreal's 3374 patch. On Direct3D 8 and OpenGL nothing changes. Most grey smoke still has its line.

Earlier in 2026-12-18's build:
- Picking up a second Handcannon gives you Dual Handcannons now, like the 9mm does. The trader swaps your Handcannon for the pair too and only charges for the second one.
- The Dual Handcannons sit closer on screen, they looked tiny with small weapons on.
- New pistol models file from That1Guy, with a mesh for the Dual Machine Pistols.
- The empty gun animation no longer plays a few shots early when your ping is high.
- A raged Fleshpound winds up his punches instead of hitting you on the first frame.
- The chainsaw's alt fire can stun a Scrake.
- A LAW rocket to the body kills a Siren at any difficulty or player count. Her scream shakes your screen half as long.
- The flashlight and muzzle flash use a lot less memory on Direct3D 8 (the stock 3369 game). This should help with the crashes on big maps when you shoot or turn on the flashlight. I couldn't test it on D3D8 here, so tell me if you still crash.
- The map editor no longer complains that it can't find KFCampaign.
- Mappers: KFRandomSpawn has an ExtraPickups list, so random spawns can hold more than 11 pickups.
- Headshots online line up better with what you see. On a server the zeds' heads used to be checked in their standing pose, so a walking or running zed's head sat in a different spot than on your screen. Melee's bigger head box also pushed the head's center around; it only makes the box bigger now.
- Your own bullet hits and tracers show up as soon as the server says you hit. Online, quick taps used to show the hit one shot late.
- A melee swing, burst or syringe heal you started right before switching weapons no longer goes off when you pull the weapon out again. The syringe could heal you out of nowhere when you drew it.
- Burning zeds near each other share one light, and there are no flame lights on low detail. A big burning group used to light up every zed in it and slow the game down.
- Start wave is on the admin panel's Rules (live) page, under Waves. You can change it before wave 1 starts. After that, use Set the next wave on the Game tab.
- ?InitialWave=7 and ?RulesSet=InitialWave=7 work in the URL and in a map vote game's Options now, so a "QuickMatch" vote that starts on wave 7 works. Before, they did nothing.

Earlier in 2026-12-16's build:
- Empty pistols keep their slides back now. The Dual Handcannons closed theirs again after the last shot, and the 9mm, Handcannon and Machine Pistol drew and holstered empty with the slide closed.
- Swap away from the 9mm, Handcannon or Machine Pistol after the new magazine is in but before the slide closes, and the slide is still back when you draw it again.

Earlier in 2026-12-15's build:
- New gun: Dual Handcannons, from the community gun pack. 500 in the trader and they weigh 8. Each one hits as hard as the single Handcannon, they fire in turn and hold 14 rounds. Sharpshooter covers them, they can be upgraded, and there's a DualHandcannons cheat.
- The 9mm is held in the same spot as the Machine Pistol, and the Dual 9mms sit a bit lower and closer. The 9mm, Dual 9mms and Handcannons kick right away when you shoot instead of easing into it.
- The trader sells the Machine Pistol, Dual Machine Pistols and Chainsaw now. The dual machine pistols cost 600 and weigh 8, twice the single one.
- Fixed the trader not letting you buy newer guns on maps with their own full sale list. The buy check only looked at the first 25 items.
- New AK-47 model with new textures, and new draw, put away and reload animations. It's more worn and scratched up now.
- Arsenal cheat gives the chainsaw too.

Earlier in 2026-12-14's build:
- The AK-47 and Python now hold their barrels pointed at the crosshair, like the other guns. The AK sat far off to the right and the Python pointed a bit left before.
- The AK-47's first shot now shows its kick. It used to get lost blending into the fire animation.
- Zeds move with more variety. Clots and Wretches can walk with a slumped shoulder or reach out as they come at you, Clots, Wretches, Gorefasts and Stalkers have two new runs, and Clots and Wretches have a new grab and claw swing. The new attacks hit just like the old ones.
- The AK-47 got a new model, new textures and new animations. They run at 60 fps now and both hands follow the gun properly.
- The Python's firing animations have more weight in the wrist, forearm and fingers.
- New gun: the AK-47. It's in the trader at the Bullpup's price and works like it, so the Commando perk covers it and it counts toward the Commando's Bullpup damage. Its shots and reload sounds are made from KF's own gun recordings, so it sounds like it belongs.
- The Python is back in the trader, single (500) and as a pair (1000), with a refinished model and new hold, kick, reload, draw and holster animations. Sharpshooter covers both. Its upgrade keeps 6 rounds now (it gave 9 before).
- The AK-47, Python and Dual Pythons have trader upgrades, and show up in the admin panel's gun lists. New cheats: AK47 and Python (Arsenal gives the AK too).
- Third community gun pack: new L85 textures and new third person and floor L85 models, a new first person chainsaw, and the Dualies draw and holster with their slides back when they're empty. With the light on the Dualies hold the right gun a bit differently, and the 9mm keeps its slide back when you switch the light on while empty.

Earlier in 2026-12-11's build:
- Syringe heals work online now. On a server the syringe could play its heal and not heal anybody.
  Now the needle lands when you aim at a teammate, even one who's moving, and you get KF1's
  messages: "You healed X" and "You were healed by X".
- Fixed a server crash on maps whose lifts have no physics setup, like KF-HelloNeighbor.
- Kill messages for the LAW, grenades, stun grenades, the Deagle's exploding rounds and shrapnel
  had the killer and the victim swapped (the Patriarch's rockets too).
- Fire on the ceiling doesn't burn for waves anymore. A fire fed by bodies in a doorway could keep
  the flames rolling along the ceiling for over a minute and a half. Now they stop after about
  12 seconds.
- LAW online: after a reload the rocket could look loaded and still not fire. The reload doesn't
  get cut off now, and the HUD shows 0 until the rocket is in.
- Second community gun pack: new 9mm, Dualies and Handcannon models, the Machine-Pistol gets a
  model of its own (in your hands, on players and on the ground), and new third person Shotgun
  and Winchester models.
- Alex Quick's chat portrait isn't squished anymore, and the ammo count has room for 3 digits
  (it used to read 1|18).
- Admin panel: giving a gun or armour to a Versus specimen player doesn't work anymore (they got
  a Shotgun and armour). Survivors still get them.
- Versus: while dead, specimen players pick what they rise as with the number keys or the mouse
  wheel, out of the specimens that wave sends. A player's specimen takes one of the wave's own
  spawns, so killing it counts toward the wave. Once the wave's last specimen is out, dead
  specimen players rise again next wave.
- Versus: the 45 second heavy clock is gone. Once the wave's last specimen is out, a specimen
  player who goes 30 seconds without hurting a survivor hands their specimen to the AI, so hiding
  can't hold up a wave. Player specimens' specials have no cooldown (same as the AI's), they
  can't be stunned or knocked down, and they jump 1.5 times as high (not the Crawler or Shade).
  These are server settings now (StallTime, SpecialRestScale, bSpecimenStuns, SpecimenJump), and
  admins can change them mid-match in the admin panel's rules page.

Earlier in 2026-12-10's build:
- KFMod254 installs and updates from GitHub now, no more archives. Get Update.KFMod254.bat from
  github.com/yoyobatty/KFMod254/releases and double-click it. It finds your UT2004 folder and
  downloads only what changed.
- Updates are a lot smaller now. KFMod's textures, sounds and models moved out of KFMod.u into
  their own file, KFModAssets.u (37 MB), which you download once with this update. After that a
  script fix only changes KFMod.u, which is 6 MB now instead of 41 MB.
- Props and grenades in a lift ride up and down with it now, in single player and online. Thin
  props used to fall through the lift's floor, and grenades bounced around, floated or got left
  behind.
- Using a mine picked up every mine on the map, and a bot walking over one did too. Now you only
  pick up the one you use. A mine also can't go off a second time when the one next to it blows.
- Trader: the Bullpup's description says 3 round bursts or full auto now (it said semi-auto).
- Fewer script errors in the log, like the ones from throwing a grenade while dead, spectating or
  playing a specimen in Versus.

Earlier in 2026-12-09's build:
- Admin panel: Revive brings a dead player back during a wave, at a player start or next to the
  team, with the starting gear or with the gear they died with (their dropped guns go away).
- Smaller magazines: Bullpup 30, Machine-Pistol 15 (a pair 30), and the Deagle and Shotgun hold 7 plus one
  in the chamber. Ammo costs about the same per round as before.
- Upgraded guns keep the right hands and sleeves, and an aimed gun rests in its aimed pose.
- Fixed bot script errors in the log on servers running the original 3369 patch.
- Hit sounds (the server's "Hit sounds" setting): UT2004's own flesh hit sound for a hit, a bit
  higher on a head hit, and a bone crunch for a kill, instead of a beep.
- Bots get clear of their own grenades better: with a wall behind them they step to the side,
  and they don't walk back into the fight until it has gone off. They hurt themselves with their
  own frags about half as much. A short lob is thrown at the right speed now.
- A prop dropped on a Versus specimen no longer carries it up on top of the prop.
- No more "Pawndied while dead" and voice warnings in the log when a player leaves.

Earlier in 2026-12-08's build:
- Physics props feel like Garry's Mod: walk into a prop to push it, slower the heavier it is.
  Light props: Use picks one up and holds it in front of you, Fire throws it, Use again or
  right click drops it. Props don't hurt anyone they hit.
- Big specimens (Scrake, Fleshpound, Patriarch) shove props out of their way by walking. Small
  ones kick a prop aside when it blocks them for a moment, so a pile of props won't hold a wave.
- Doors push props out of their way when they open or close, instead of shutting through them.
- Online, a prop you hold now sits steady in front of you instead of shaking, and it stops at
  walls and doors instead of going through them. Fire with a prop in hand only throws it, it no
  longer fires your gun too. Props other players move look smoother too.

- New gun models from a community member (Animations\KFWeaponModels_New.ukx): Bullpup,
  Shotgun, Winchester, Crossbow and Hunting Shotgun, with new arms and animations. The Shotgun and
  Winchester have new floor models too.
- Shotgun and Winchester load a shell at a time with their own start, shell and end moves.
- Bullpup: a quicker reload when a round is still chambered, and the long one (charging handle)
  when empty.
- Shotgun: right click aims down the sights now, like the Winchester: quick to raise, zoomed in,
  and steady when you walk aimed.
- Crossbow: a new scope view, remade by a community member.

Earlier in 2026-12-07's build:
- Welder and Med-Syringe are in slot 5 now (was 6). Pressing 5 brings the Syringe first, then
  the Welder.
- Trader: an upgraded grenade or knife (Singularity, Disco, Boomerang Blade and the rest) has a
  REVERT button that turns it back into the plain one for the same share of its price a sale
  gives. The plain one no longer shows on the shop list while you hold its upgrade.
- F2 chat (InGameChat) shows the chat again; the lobby's chat box had taken its lines.
- Scoreboard: dead players keep their ping, PPH and time. The spectator line leaves out WebAdmin
  and demo recorders, and sits small and gray under the rows on the right.
- A spectator can join from the lobby (goes into the lobby) and once the game is over (plays from
  the next map).
- ShowDebug no longer draws the head hit spheres in online games.
- Versus: the heavy specimen (Fleshpound, Scrake) now has 45 seconds to hurt a survivor before
  the AI takes it over (was 20).
- Versus: the patience bar no longer shows on a player's next specimen (a Crawler, say) after
  their Fleshpound or Scrake died.
- The archives no longer carry the UnrealScript source files (.uc); the game needs only the
  packages in System.
- Spreading fire costs a little less: the scorch and glow on burning walls update 20 times a
  second instead of every frame, and fully dark patches are no longer drawn.
- Bots no longer walk back and forth by their post when no specimen has come for a while. With
  you leading they stay where you hold; in a squad a bot leads they go and find the last
  specimens and keep going until they meet one.
- Bots no longer buy the Crossbow's Stinger upgrade (its bolts burst on them too often). They
  keep fighting the Patriarch with the plain Crossbow.

Earlier in 2026-12-06's build:
- 9mm Pistol, Dual 9mms and Handcannon: an empty pistol no longer shows a round in its open
  breach. After the last shot the slide locks back on an empty chamber, and in an empty reload
  the next round shows only once the fresh magazine comes up, riding on top of it as it goes in.
- Spreading fire: twice as fast at every stage. Walls, wood and furniture catch sooner, flames
  race up the walls and across the ceiling, and a room goes up in about 7 seconds (was about 15);
  each patch also burns out sooner, so a room's fire is over in about half a minute. It still
  spreads only a room or two from where it started. The flamethrower's puddles and vapour and
  burning specimens play as before; a fire nade's hit now lights a plain wall at once.
- Magnum Revolver: a new first-person model of KFMod254's own, a six-inch revolver in worn blued
  steel with a black rubber grip, held in both hands. The hammer falls and cocks, the cylinder
  turns a chamber with each shot, and the reload swings the cylinder out, punches the empties out
  and loads all six from a speedloader with the open chambers turned toward you.
- Versus: the survivor bots no longer hit specimen players with nearly every shot. KF's guns gave
  the bots no aim error at all, whatever their skill (9 shots in 10 hit, 3 in 4 on the head, even
  from far off); against a specimen player they now aim as a skill-5 player would, missing high and
  low as well as to the side: about half their shots hit, a quarter on the head. AI specimens are
  aimed at as before, in every mode. Server setting: Bot aim at specimen players (5; 0: as before).
- Versus: a specimen player's specimen has twice the health (the Fleshpound and the Scrake keep
  theirs), and its head 1.5 times that. With the bots' new aim about 40% of their lives hurt a
  survivor over a match: more against early-wave pistols, fewer against late-wave rifles (was
  about 25%). Server setting: Specimen player health (2).
- Versus: a specimen player already knocked over is not knocked over again by the next blow: two
  knife hits in a row held them on the floor for nearly 3 seconds.
- Versus: a specimen player's head is no longer an easy one-shot. It has 1.5 times the health it
  had, and a head hit on a player's specimen does at most 1.25 times a body hit, whatever the gun
  or perk (it was up to 4 times). The heavy specimen (Fleshpound, Scrake) keeps its weak head.
- Versus: the bot specimens rise close to the survivors, out of their sight, facing them (400 to
  800 units away, as a specimen player's ghost can; up to 1600 when the survivors can see all of
  that), instead of in the map's far spawn areas.
- Every mode online: an AI Fleshpound in a rage hits with its rage blow, as in single player (it
  kept its normal blows and spin on servers).
- A thrown or knocked prop no longer lifts a body up a wall or swings its view round when it
  hits someone standing against a wall, nor carries up someone standing on it. For Versus the
  No Karma mutator is recommended: it removes the physics props, which can push and trap bodies.
- Zombies: with 2 or more players the early rounds come faster and bigger: each player past the
  first adds one specimen to a squad and makes squads come 20% sooner. Solo is unchanged.
- Every mode: no specimen rises where a survivor can see it or within 400 units of one (about
  half rose in sight in the Zombies rounds); it rises a little further on, out of sight.
- Zombies: power-ups spread out (never two within one pick-up's reach) and float at the same
  height over open floor everywhere, instead of stacking up on one spot.
- Zombies: prompts show your Use key ("Press E to buy") instead of [USE].
- Zombies: when you are downed you get your pistol and can shoot (the best pistol you carry), and
  the seconds left show at the end of the bleed-out bar. Once revived your gun comes back.
- Guns: every gun model is smoother and sharper, with the stock look kept. Round parts (barrels,
  tubes, scopes, grips, handles) have twice the sides; every gun texture has twice the detail and
  the gloves and arms four times, with the same colours and metal shine. Edges that drew black
  lines or smeared streaks now show the paint next to them, and the Deagle's rear sight is no
  longer see-through.
- The mine you carry and the 50 Cal no longer draw a pale green placeholder texture, and the
  50 Cal's hands wear the standard gloves.
- Guns lying on the floor use the same sharper textures as the guns in your hands.
- New files KFGunModelsTex.u and KFGunModels.u in KFMod254\System (servers send them to players
  who join, about 45 MB).
- Versus: the lobby lists the players by team, with the side each team plays first ("Team A
  (Survivors first)"), and has a Switch Team button. When the match begins, teams two or more
  players apart are evened out.
- Versus: when you are killed, the view turns to your killer for 3 seconds: "Killed by Name: 54
  health" (a survivor's health then), "Killed by Name (Gorefast)" or "Killed by a Gorefast".
- Versus: after the second half, a table shows each player's kills, damage, head kills and deaths
  as a survivor, and damage, kills, specials used and time alive as a specimen, with the best of
  the match.
- Zombies and every KF mode: specimens no longer stop rising for the rest of a round when the team
  holds still in sight of the only other open spawn area (KF-ManorZombies' start).
- Versus: bot specimens fill the specimen side while it has fewer players than the survivors. Each
  empty place is an AI specimen of the kinds players rise as, with half again a wave specimen's
  health; it rises with the wave and again 8 seconds after it dies, until the wave ends, and does
  not count towards the wave. Specimen players see them in their team list ("Bot Gorefast").
  Server setting: Bot specimens (on).

Earlier in 2026-12-05's build:
- Versus: every specimen has a special on Alt-Fire with a rest after it, shown at the bottom right
  (a red bar while it runs, the seconds left while it rests, "ready" when it is back): Clot grab,
  Crawler and Shade pounce (Jump is a long leap), Stalker shroud, Gorefast sprint, Bloat bile,
  Siren scream, Wretch frenzy, Fleshpound rage, Scrake charge.
- Versus: a player specimen's head holds three quarters of its health, so one head shot no longer
  takes a fresh specimen out. The half ends after the last survivor's death without errors, a
  ghost can rise no closer than 400 units to a survivor, and a pounce rises no higher than a jump.
- Survivors and specimens no longer get stuck inside physics props (chairs, pews, bins, drums) that
  fall on them, are thrown at them or that they walk into: the prop lets them walk out.
- Versus: Crawlers and Shades walk out of piles of small things (the skulls before the altar) where
  they stood stuck with forward held, and their view no longer turns by itself after brushing a
  fallen pew.
- Sergeant Masterson, the campaign's last fight, shoots while he charges at you (a typo kept his
  gun quiet then), and when he loses sight of you he may fire at the spot you hid at. He and the
  campaign's other soldiers no longer put errors in the log (their AI read them as specimens).
- The Patriarch's blood and smoke from blasts sit on his body (they went to a bone he hasn't got).
- A dropped mine tells only players "Press USE key to pick up"; a specimen walking onto one no
  longer puts an error in the log.
- The Endless cheat Pace takes both speeds: Pace 300 700 (the second number was always lost).
- Bots following you stay close without getting in your way. Each keeps a spot of its own round
  you (they took random spots, some in front of you), steps aside when you walk at it, and no
  longer jitters or walks back and forth while you stand still. In a doorway they leave the way
  on past you open.
- Bots following you fight back the moment their specimen comes back into view, and look where
  they last saw it.
- Reloads come in pieces now, like Ballistic Weapons. Reloading a magazine gun with rounds left
  skips the slide and keeps the round in the chamber, so you end with one more (9mm: 16, not 15)
  about a quarter second sooner. An empty reload works the slide. The rounds count the moment the
  magazine clicks in; the gun shoots again when the animation ends.
- Pistol slides lock back after the last shot and stay back until you reload.
- The Lever-action and the pump Shotgun load shell by shell. Fire stops the reload and shoots.
- Lever-action, Crossbow and LAW: the shot and the load after it are two moves. Switch away
  mid-load and the load is given up; draw the gun again and it loads first.
- Bots keep loading an empty Lever-action or Shotgun while no specimen is near, and no longer put
  a gun away halfway through its load.
- Versus: specimen players get their own screen instead of the survivors' (no cash, armour or ammo):
  name and health at the bottom left, what Fire, Alt-Fire and Jump do at the bottom right (a bar
  while a sprint, charge or pounce builds up), the wave and specimens left along the top, and
  team-mates at the top right.
- Versus: a specimen's hits now feel like hits: a red X at the centre (bigger for a kill), a
  flesh-hit sound, a small view kick and the damage number.
- Versus: specimen vision brightens only dark places (it lit a whole map bright green), under a
  faint red tint. Survivors behind walls show as red outlines, team-mate specimen players in green.
  Picking the specimen side in the lobby no longer leaves the screen black until you rise.
- Versus: Crawlers and Shades step up stairs instead of riding the steps as one wall, roll the view
  over when they drop off a ceiling (it froze or swung round), keep no more than their run speed
  when they jump off a wall (it could throw them into the ceiling), and no longer climb survivors or
  other specimens.
- Versus: a closed door that is not welded opens for a player's specimen as it does for the AI ones.
  Welded doors stay shut.
- Versus: online, half 1 no longer ends the moment it starts when every player picked the specimen
  side.
- Zombies and Versus: on servers with a break under 5 seconds the wave number now goes up on the
  screen and the scoreboard (it showed wave 1 all match).
- Versus: playing a specimen feels right now. No more being flung into the air off a survivor or a
  step, getting stuck hovering just above the floor, or lying knocked down for almost 5 seconds
  (2 now). Your view stays out of bodies and walls, you can't rise inside a loose prop, and a swing
  holds its ground against a survivor instead of sliding round him.
- Versus: Crawlers and Shades walk walls properly: no flipping between two close walls, they let
  go of a spot where they can't move, and they stop at a survivor instead of hopping on him.
- Versus: switching sides or dying puts you straight into the ghost view (online it sometimes came
  late), with no "You were killed by" left on screen.
- Versus: 4 waves a half. Specimen players get their own wave messages ("Wave 2 of 4: hunt them
  down!") instead of the trader ones, and the half ends after its last wave: no boss wave unless
  the server turns on bVersusBoss under [KFMonsterVS.VSGame] in KFMod254.ini.
- Every blood splat now shows. About four in ten never appeared (from shots, melee hits and
  blasts alike): their size came out below zero, which draws nothing. Expect more blood, in
  two sizes.
- Damage numbers: each of your hits shows the health it took, floating up from what you hit. One
  number a shot, one for a whole shotgun blast, and burning adds up in orange. On by default in
  every mode; untick Show damage dealt in Settings > Game to hide them.
- Zombies mode: the round number now sits at the bottom left in dark red, and pulses when a new
  round begins (it was top right). Chat and the picture of whoever is talking moved up out of
  its way.
- Bots no longer blow themselves up with their own grenades near a Siren: her scream sets off
  any grenade in front of her, so a bot holds its grenade while a Siren close by is screaming
  or facing it.
- Bots no longer walk off for crossbow bolts stuck in walls out of their reach, and give up on
  ammo they can't get to instead of standing under it.
- Bots fight with the guns they upgraded at the trader: a bot carrying a Deadeye used to fight a
  quarter of the time with its plain Deagle.
- The pump Shotgun has new animations: a hard kick that springs back like a real recoil (the push,
  the muzzle climb and the roll peak one after another), then the gun rolls over for a quick rack
  slammed home after each shot, held off to the right so it no longer covers the crosshair, and a
  new draw where the gun swings up and the hand slaps onto the pump. The hands hold the gun
  properly: the left thumb stays on the pump while racking, no finger sinks into the gun, and the
  trigger finger lifts off the trigger during the rack. It now reloads a shell at a time, the
  thumb pushing each one in: fire to stop the reload with what is loaded, and an empty gun gets
  racked once the shells are in.
- Props you kick or shoot online now move as smoothly as they do offline: no more jumps or
  sudden turns when a prop gets knocked about on a server.

Earlier in 2026-12-04's build:
- Zombies Sprint in Settings > Game: tick it and in every mode your gun drops and tilts while you
  sprint and bobs harder, as in Zombies mode. It is off unless ticked; Zombies mode always has it.
- Support Specialist: with the perk the Shotgun (and its Dragon's Breath upgrade) fires 25% faster
  and reloads 50% faster. The Gale Cannon, the Hunting Shotgun and the carry limit are as before.
- Spreading fire: it is louder (a crackling roar from the fire nearest you), burning ceilings
  show rolling balls of fire under dark smoke instead of flat sheets, wooden furniture and crates
  catch and burn too, and burnt walls show charred grain and grey ash with embers glowing in the
  cracks.

Earlier in 2026-12-03's build:
- Spreading fire: the flamethrower and fire grenades set wood and plain walls alight. The fire
  climbs walls, rolls over ceilings and can fill a whole room, burning for about a minute; metal
  and stone don't catch. Its flames hurt like the flamethrower's fires on the ground. Burnt walls
  and ceilings stay charred, their embers cooling, for the rest of the match.
- Admin panel: the Esc menu's Admin panel button now shows after AdminLogin, and heal, armour, ammo
  or a weapon given to a player who is a Clot go to the body they come back in.
- Host and solo menus: the end game boss (Patriarch, King Fleshpound or Abomination) is picked on
  the Game Rules tab as "End game boss", next to Use EndGame Boss (View Advanced Options), in solo
  and Endless games too. It used to sit alone on the host menu's Server Rules tab.
- Hunting Shotgun ammo is about a third of the price it was: a shell costs 6.50 before the
  difficulty's prices (it was 20, eight times a Shotgun shell).
- The BFG fires only when aimed, like the LAW: aim, then fire; it holds the aim through its
  charge and lowers it after the shot.

Earlier in 2026-12-02's build:
- Admin panel (J, or the Esc menu's Admin panel button; for logged-in admins and the host): heal,
  armour, ammo, god mode, cash, a weapon, bring, go to, spectate, kick and ban a player; smite one
  (blow up, launch, freeze, or a Clot until the wave ends); start or end a wave, set the next wave,
  more trader time, the specimen limit, end the match; spawn specimens or pickups at your
  crosshair; events (rush, nuke, holdout round, a random gun for all, cash rain, next wave all one
  specimen, a wave twist, giant or tiny specimens); and the server rules of the match being played,
  changed at once. Everything done is said in chat.
- Control hints: short tips that name your own key when it would help, like reloading when the
  magazine runs low, healing when you're hurt, or finding the trader between waves. Each one shows
  once. Turn them off in Settings > Game > Show Hints; type ResetHints in the console to see them
  all again.
- Server rules page: in the host or solo menu's Game Rules tab (View Advanced Options ticked), the
  Rule set row opens a page with preset cards, the rules by category with sliders and checklists of
  guns and specimens, what differs from Classic, and what players will see.
- The trader line (Find Trader) only shows a way a player can really walk: no jumps higher than
  you can make, no drops that would hurt, and nothing through spots blocked to players.
- Bots: a few stock bot bugs fixed. Bots finish jumps they used to break off, no longer react to
  rocket warnings that are out of date, and no longer dodge the Patriarch's chaingun while it is
  already hitting them.

Earlier in 2026-12-01's build:
- Server rules: server owners can set prices, the trader, the starting kit, banned guns, specimen
  health, damage and speed, wave size, the boss, rewards, elite specimens with a coloured glow,
  wave modifiers (Fast, Sirens, Low Gravity, Darkness, Clot Rush and more), presets and a preset
  vote. In the host menu, the solo game menu, web admin or on the command line; see "Running a
  server" above and ServerRules.txt. With nothing set the game plays as before.
- Keys: new players start with every Killing Floor key bound: R reload, middle mouse fire mode,
  Shift sprint, H perks, G grenade, B toss cash, Q quick heal, F flashlight, V quick melee
  (Zombies), M find trader. If you played before, your keys stay as they were: bind the rest in
  Settings > Input > Configure Controls, at the bottom under Killing Floor.
- Sprint starts when you hold the key before you move, and tossed cash no longer lands straight
  back in your own pocket.
- The Find Trader key now shows on its own row in the controls menu (it showed under Find Red
  Base).
- Bots die less and win more on the harder difficulties, beat the Patriarch on Suicidal most of
  the time, and spend their cash on the trader's upgrades of their guns. Specimens stuck for good
  no longer hold up the wave.
- Effects: fire burns orange instead of white and purple, blast smoke is grey and brown, shotgun
  flashes and the cryo burst no longer white out the view, gore haze clears sooner, and small
  blasts show their fire flash again.

Earlier in 2026-11-28's build:
- Zombies: the game no longer lags or freezes when a player dies. The Zombies-mode specimens have
  no eating animation, and the ones that went to eat the body anyway held up the whole game until
  it was gone. They now leave the body alone. Specimens in the other game types eat as before.
- Online aim: with a high ping your shots go where your crosshair was when you fired. Before, above
  about 100 ms the server fired them from its own, older copy of your aim and spot, so they could
  land a degree or more off during recoil or while turning. Projectiles now head for the crosshair
  instead of flying beside it, and the crosshair stays on your aim while the screen shakes.
- Bug sweep fixes:
  - Upgraded weapons get their perk's bonuses like the gun they came from (Phase Rifle, Event
    Horizon, Twin Lasers, Sunspot, Cryo Cannon, Railgun, Gale Cannon, BFG and the rest). The Void
    Executioner's blast counts for the Berserker.
  - Grenades, rockets and other blasts never count as headshots.
  - A bot giving cash to a player who leaves or dies no longer crashes the game.
  - A Patriarch who can't find room to spawn no longer hands you the win after a minute.
  - A raging Fleshpound no longer floats or flies at you after starting to climb something, and now
    thaws and bleeds out without a head as it should.
  - Far-off specimens move properly on dedicated servers when a player can see them, and no longer
    bunch up inside each other.
  - Picking up a 9mm keeps your Wasp's upgrade and ammo. Dropping Hellcats no longer copies the
    upgrade. Twin Lasers and the Sunspot can be thrown and sold, and leave you a plain 9mm.
  - The Bullpup's burst mode really fires faster and tighter.
  - The Executioner's flying cut no longer hits or teleports through walls.
  - Stinger bolts no longer stick in and blow up team-mates, and bolts can't be picked up before
    they burst.
  - Bots weld only doors they are next to, and no longer stand unarmed at sealed doors in Zombies.
  - Toggle Aim and the cash throw amount work in every game mode right away; no UT2004 "Try a
    Mod" window in the server browser; the All Killing Floor games search stops when you pick
    another game type.
  - Many smaller fixes for online play, the HUD and the menus.
- Fixes from player feedback:
  - Dual 9mms and dual machine pistols fire left and right in turn again (after aiming or a
    weapon switch only the right one fired).
  - Picking up a Handcannon while you have the Event Horizon no longer adds its ammo to the
    Event Horizon. The same went for the other upgrades built on a gun (Bile Barrels, Gale
    Cannon, Railgun and more).
  - A dropped upgraded weapon stays upgraded when it is picked up again (the Dragon's Breath
    came back a plain shotgun).
  - One-hit kills (Endless and Zombies) now kill Fleshpounds and Scrakes with any weapon. Only
    the bosses are spared.
  - Fire from burning bodies no longer hurts players.
  - A Siren's scream stops shaking the screen when she dies, and an old scream no longer
    shakes it out of nowhere.
  - Real first-person death looks out from the eyes instead of from inside the head.
  - Zombies: holding use repairs barricades again even if you changed the Use key in the
    controls menu, and dying in an online game no longer slows the game to a crawl.
  - Starting a map straight from the command line no longer crashes at the lobby.
  - The Cryo Cannon freezes Fleshpounds, the Endless Nuke kills them, and a stuck Fleshpound is
    sent back into the wave instead of holding it up.
  - A dropped upgraded pair of 9mms stays upgraded when someone else picks it up.
- The HUD back to 2.52's layout without the stretching: the bullet after the rounds in the ammo
  row, the numbers their old size, square cells in the weight bar, the map's tint over the HUD
  again, and the clock's digits filling its window, centred.
- Server browser: an old saved game type of * (every UT2004 server) is now All Killing Floor
  games.
- The scoreboard shows health as a number, coloured by how hurt the player is, and lists
  spectators under the players.
- Toggle Aim in Settings > Game: press alt fire to aim and again to lower the gun (off by
  default: hold to aim).
- Muzzle flash light 10% dimmer, and weapon sway settles back about twice as fast.
- Server browser: a Favorites tab, and "All Killing Floor games" lists every KF game type at
  once.
- Team VS KF: server setting "Player specimens" picks what players can rise as, e.g.
  "Fleshpound" or "Clot, Gorefast, Scrake".
- Big waves run lighter: specimens far from every player and out of sight think, look about
  and walk more cheaply, and the enemy search and noise checks skip work that changes nothing.
  With 100 specimens their physics takes about a fifth less time and their pathing about a
  third less. Server settings sit in KFMod254.ini under [KFMod.KFMonsterController] and
  [KFMod.KFMonster]; bFarMove=False keeps far specimens on normal walking.

Earlier in 2026-11-22's build:
- Fifteen more trader upgrades: the Sunspot, Gale Cannon, Event Horizon, Bile Barrels, Phase
  Rifle, Sludge Thrower, Twin Lasers, Hive Darts, Boomerang Blade, Gravity Maul and Singularity
  Grenades, and some silly ones: the Bowling Launcher, Disco Grenades, Inflator and Fish.
- The trader offers upgrades for guns it doesn't sell, like the 9mm.
- Damage you can see on specimens: arms shot off, stumps that drip and leave trails, flinches
  where they're hit, wall slams, lasers that seal and char cuts, plasma scorch, acid burns and
  venom that swells the head. Burning specimens darken instead of flashing bright.
- Better frame rate with the BFG: its blast and lens cost less and a crowd no longer dies in a
  single frame. Bots also cost less to run.
- Hit blur no longer wipes specimens off the screen, and heavy hits shake the camera less.
- A rebuilt trader: your gear on the left, the item card with its UPGRADE button in the middle,
  the shop on the right. Many weapons can be upgraded, and some turn into something new: the
  LAW into the BFG or the Gore Cannon, the Bullpup into the Railgun, the Crossbow into the Cryo
  Cannon and the Axe into the Void Executioner.
- Quake and Half-Life style player movement.
- Endless: power-ups, glory kills, and two new bosses, the King Fleshpound and the Abomination.
- Team VS KF rebuilt.
- A rebuilt flamethrower, bodies cut in two at the waist, and gunfire and blasts heard from afar.
- Zombies game type.
- Screen effects: bloom, hit blur and vivid colours, each with its own option.
- A shadowed flashlight that lights the world and casts shadows (Direct3D only).
- Night vision for the Commando: hold F. A tap of F, for every perk, takes out the 9mm and
  switches its light.
- Default keys for the mod's actions: E (hold to repair and revive in Zombies), Q quick heal,
  V quick melee (Zombies), F flashlight and night vision. Keys you have already set are kept.
- Reworked gore, blood and fire, melee swings and view shake.
- 127 remastered weapon sounds.
- Smarter specimens: they spread out and swarm, Gorefasts and Crawlers lead a moving target,
  and they spawn further away from players.
- Smarter bots: better at the trader, with dropped weapons and when cornered, and they now hold
  positions, heal the team and use grenades.
- Fixes for perks, the trader, the lobby, the HUD and the scoreboard, and many multiplayer fixes.
- Better frame rate in heavy fights: bodies at rest, bullet holes and fires cost less.
- The trader's first aid kit is priced by the health you are missing, as armour is priced by the
  armour you are missing.
