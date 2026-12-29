# DEAD TRAIL - Demo

A first-person body-cam horror shooter. Night woods, a flooded swamp, a steelworks and an underground station. Four levels, and something is wrong with the animals.

**Version 2.9** (newest update: 2.9.7, December 29, 2026)

**This is an early demo, still rough in places. It is not the final version of the demo, and certainly not the finished game.** Four levels are here, about half an hour each depending on how you play. Twenty are planned. Things will still change, and some of what you see will be replaced by something better. What changed in each update is in the [release notes](CHANGELOG.md).

## Why it exists

It began with one question: how real can a game look and feel inside an ordinary web page?

Dead Trail is written in JavaScript with Three.js. There is no game engine underneath. The creatures, the weapons, the physics, the water, the wounds and the way a hand closes around a magazine are all its own code. I love writing JavaScript, and I want to show how far it can go.

If you like it, tell somebody, show it to somebody, or [write down what you think](https://github.com/gamthe3rd/dead-trail-demo/issues). The more people talk about it, the more gets made.
## [Play it in your browser](https://gamthe3rd.github.io/dead-trail-demo/)

Nothing to download or install. Use Chrome or Edge on a Windows computer with a real graphics card. The first start of every level takes the longest, possibly a few minutes. If the picture stands still, it is still working. Next time is much faster.

## [Or install it on Windows](https://github.com/gamthe3rd/dead-trail-demo/releases/latest/download/Dead-Trail-Demo-Setup.exe)

1. Download **Dead-Trail-Demo-Setup.exe**, about 1 GB.
2. Open it, choose **Install**, and wait a moment.
3. Choose **Play now**, or use the Dead Trail Demo icon on your desktop.

If Windows shows a blue warning, choose **More info**, then **Run anyway**. It appears because the program is new and not signed yet. You can remove the game like any other program, under Settings, Apps.
## [Or download the files](https://github.com/gamthe3rd/dead-trail-demo/archive/refs/heads/main.zip)
One zip file, a little under 1 GB. No account and no installation needed.

1. **Unzip it first.** Right-click the zip and choose **Extract All**.
2. Open the folder and double-click **PLAY** (it may be shown as PLAY.cmd).
3. The game opens in your browser. Chrome or Edge works best. Keep the small black window open while you play.

If Windows says *Windows protected your PC*, click **More info**, then **Run anyway**. Windows shows this for games from makers it does not know yet.

**You need:** Windows 10 or 11 and a real graphics card. We aim for an NVIDIA RTX 3060 or better. Headphones help. Mouse and keyboard, or a controller.

**Warning:** dark, loud and very bloody. Not for children.

GAM3 Studios. All rights reserved; the sounds, scans and libraries listed under Credits keep their own licences.
## Controls

The game shows only the buttons for whichever you are using. The full list is also in the menu under Controls.

| Action | Mouse and keyboard | Controller |
| --- | --- | --- |
| Move / look | W A S D / mouse | Left stick / right stick |
| Run | Shift | LB |
| Crouch | C | B |
| Weapon light | F | Y |
| Fire, or strike with the knife | Left click | RT |
| Steady aim | Right click | LT |
| Reload / check the magazine | R / hold R | X / hold X |
| Change weapon | Q, or 1 2 3 for the guns, 4 for the knife and 5 for the submachine gun | RB |
| Rifle and submachine gun: change how it fires | V | D-pad left |
| Grabbed: shove / shoot / knife | Space / left click / E | A / RT / X |
| Open the bag | Tab | D-pad up |
| Pick up, open, search a body | E | X |
| Pause | Esc | Menu |

Press any controller button once if the browser has not noticed it. Browsers may hold sound back until you click or press a key once.

## Wounds and healing

- Every part of the body keeps its own wounds. A second bite on the same arm is much worse than the first, and anything left alone gets worse over the next minutes.
- A bad arm spoils your aim. Bad legs make you stagger, then limp, then sit down: you can drag yourself along and still shoot, one at a time. A blow to the head leaves you reeling.
- Clean the wound first, then ointment, then bandage. A bandage helps at once. Painkillers take a while, or a few seconds if you chew them, and they wear off.
- You cannot patch yourself up with something right next to you, and a hit interrupts it. Painkillers and adrenaline are the exception.
- The adrenaline shot is very rare. It only matters when you are dying, and the pain comes back.
- Supplies are in medical cabinets, on shelves and tables, and on the dead. Bodies are more likely to have what you are short of.

## Ammunition

9mm for the Waker 9 pistol and the Vonk S9, 5.56mm for the Stroper R5 rifle, 12-gauge buckshot for the Donder 12 shotgun. The bag has eight slots. When everything is empty there is still the knife.
## Rules

- Zombies die only from headshots: three each, four for the last one. Body shots knock them back and stagger them, but less than a headshot.
- Shoot a zombie in the leg and it goes down, then crawls after you. It still needs headshots to die.
- The silverback is hurt only through his eyes. Shoot out both, his skull breaks open, then shoot the brain. Once blind he hunts by sound, so fire, then move away slowly. If he picks you up, hitting an eye makes him drop you; otherwise he throws you. He also digs up stones and throws them: when he reaches into the ground, get ready to step aside.
- The opossum takes three body shots. One head shot or one good strike with the knife ends it. The opossum may only be playing dead.
- Swamp zombies follow the same rules. Some come up out of the water.
- Alligators dive when hit and come up closer. If one clamps on and rolls, keep shooting it: three hits make it let go.
- The giant alligator: shoot out both eyes (several shots each). Its mouth opens and a snake comes out. Shoot the snake's head until the skull breaks, then shoot the brain. On some strikes you get a short chance to catch its jaws (Space, or A on a controller) and hold them off. On the others it bites.
- Factory spiders drop off the walls and leap. Any hit hurts them; one or two close shotgun blasts kill.
- The giant spider: shoot out its eight eyes (up to three hits each, one hit per eye per shot), then shoot its head until it dies. Blind, it feels for you through the floor and loses you for a moment after every lunge.
- The bats are blind and find you by sound. A silenced gun, and standing still, make you much harder to find. The giant bat is hurt most at the head and ears; when it has hold of you, fight it off or shoot it.
- If you die, you start again at the last checkpoint. The giant spider has its own, right where the fight begins.

## Picture quality

Settings has a Picture quality choice: Automatic, Low, Medium, High or Ultra. Automatic watches how fast the game runs and picks for you. The game needs roughly 2.5 to 3.5 GB of graphics memory on Low, and more on the higher settings. It has only been run on a fast computer (RTX 4090) so far, so on a slower one try Low first if it stutters.


## Credits

### Sounds

`assets/audio/` holds 33 MB of recordings, all released into the public domain (CC0):

- 9mm Walther PPQ shots and AR-15 rifle shots, from *The Free Firearm Sound Library* by Ben Jaszczak, Brian Nelson, Kevin Heras and Matthew Nanney (opengameart.org).
- *Handgun Reload Sound Effect* by zer0_sol (opengameart.org).
- Shotgun: *shotgun-reload-sound-effects* by zer0_sol and *gunshot-sounds* (opengameart.org).
- Shotgun blast (Rev 17): Freesound [438567](https://freesound.org/s/438567/) and [675673](https://freesound.org/s/675673/) by craigsmith, [876002](https://freesound.org/s/876002/) and [876004](https://freesound.org/s/876004/) by SignatureSoundsOrg.
- Factory: *100-cc0-metal-and-wood-sfx*, *100-cc0-sfx-2*, *rain-loopable* and *door-open-door-close-set* by qubodup (opengameart.org).
- Zombie, alligator, boss, gore and water sounds (`creatures.ogg`), cut from these opengameart.org packs: zombies-sound-pack, zombie-skeleton-monster-voice-effects, zombie-moans (darsycho), zombie-moans-01-by-emopreben, zombie-noises-and-moans, undead-moans, big-scary-troll-sounds, cc0-deep-monster-roar, monster-or-beast-sounds, monster-snarls, bear-growls, t-rex-calls, 80-cc0-creature-sfx, 80-cc0-creture-sfx-2, 2-wooden-squish-splatter-sequences, squish-sounds-effects, ripping-into-meat, fleshy-bone-breaksnap-sfx, deep-bone-crackbreak-sfx, impact (qubodup), 40-cc0-water-splash-slime-sfx, 6-short-water-splashes, water-splash-and-sand-footsteps.

The length of the pressure wave was set by measuring 9 mm pistol lab recordings from Montana State University (NIJ award 2014-DN-BX-K034). Those recordings are not included.

### Scanned material

From ambientCG, released into the public domain (CC0): the moss that grows on rocks, roots, logs, boards and walls (Moss001, https://ambientcg.com), worked into `assets/moss/`.

From Poly Haven, released into the public domain (CC0): the models in `assets/` (`rock_moss_set_01`, `tree_stump_01`, `dead_tree_trunk`, `dry_branches_medium_01`, `fern_02`, `nettle_plant`, `shrub_02`, `shrub_03`, `shrub_04`, `shrub_sorrel_01`, `grass_bermuda_01`, `grass_medium_01`, `grass_medium_02`), the night sky lighting in `assets/`, and the surface textures listed in `textures/CREDITS.md`.

### More sounds

Alligators and heavy water in level 2 (Rev 28), from freesound.org. Cut, slowed down and layered for the game.
Under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/):
- [689966](https://freesound.org/s/689966/) Female alligator bellow and juveniles answer, SMNWR, by KevinSonger
- [98335](https://freesound.org/s/98335/) Large Splashes.wav, by CGEffex
- [273834](https://freesound.org/s/273834/) Big Splash.wav, by darcydunes
- [811439](https://freesound.org/s/811439/) WATRSplsh_Water Splash, Big, Dive Into Water, Person or Animal_Nicholas Judy_TDC, by designerschoice
Under CC BY 3.0 (https://creativecommons.org/licenses/by/3.0/):
- [272408](https://freesound.org/s/272408/) 1F+1M-GatorsBellowingCalusaNatureCenter.mp3, by Astronomica. Credit: Calusa Nature Center Planetarium
- [241978](https://freesound.org/s/241978/) 2014-tree-frogs4.aiff, by alienistcog
Public domain (CC0):
- [675513](https://freesound.org/s/675513/) S27-21 Alligator hiss twice.wav, by craigsmith
- [437933](https://freesound.org/s/437933/) G12-01-Alligator Growl.wav, by craigsmith
- [527844](https://freesound.org/s/527844/) Alligator Growls 02.wav, by D.jones
- [403373](https://freesound.org/s/403373/) Crocodile scream (Amazonian Rainforest), by felix.blume
- [320330](https://freesound.org/s/320330/) jump into water splash sound.wav, by NIkhill Kumar
- [737644](https://freesound.org/s/737644/) Rocks Thrown in Water, by Kraftaggregat
- [583348](https://freesound.org/s/583348/) Rock Splash, by Fission9
- [679403](https://freesound.org/s/679403/) frantic splashing, by adviseme333
- [467414](https://freesound.org/s/467414/) Gallant.Alabama.BarredOwl.wav, by JPBILLINGSLEYJR
- [475261](https://freesound.org/s/475261/) Katydid1.mp3, by JPBILLINGSLEYJR
- [479833](https://freesound.org/s/479833/) R28-18-Single Frog Chirps.wav, by craigsmith
- [415317](https://freesound.org/s/415317/) grince21.wav, by ebanse
- [726217](https://freesound.org/s/726217/) Tree creaks, by Sacha.Julien
- [686115](https://freesound.org/s/686115/) Crab Orchard Grassy Bay water splashes, by kvgarlic
- [706977](https://freesound.org/s/706977/) Angry snake hissing. OWI.wav, by JesterWhoo
- [846337](https://freesound.org/s/846337/) Reptiles - Snake; Mexican Black Kingsnake, Short Hiss and Lunge, by TheKingOfGeeks360
- heronNps: Great Blue Heron.ogg, National Park Service, via Wikimedia Commons (public domain)
- heronFl: Great Blue Heron1.ogg, G. McGrane, via Wikimedia Commons (public domain)

### More sounds

All from freesound.org, all released into the public domain (CC0). Some are cut or shortened.

- [251648](https://freesound.org/s/251648/) kick cardboard box, by myluckyfeet (Rev 27)
- [828629](https://freesound.org/s/828629/) pushing cardboard box, by c64cosmin (Rev 27)
- [443043](https://freesound.org/s/443043/) Cardboard_Box_Edited, by AmberdeMeillon (Rev 27)
- [350618](https://freesound.org/s/350618/) soda bottle open, by supersnd (Rev 27)
- [422263](https://freesound.org/s/422263/) Drinking water from a glass, by seenms (Rev 27)
- [119856](https://freesound.org/s/119856/) Shaking Pillbottle.aif, by kbnevel
- [128160](https://freesound.org/s/128160/) Diesel Truck Idling Front.wav, by ibirdfilm
- [171620](https://freesound.org/s/171620/) Mag drop:table.mp3, by Pjkasinski3
- [210102](https://freesound.org/s/210102/) Brass bullet shell casing drop onto concrete, multiple takes, by GrayJoy
- [212463](https://freesound.org/s/212463/) Barrel Bangs, by unfa
- [262516](https://freesound.org/s/262516/) Metal Sheet Hit, by Stereo Surgeon
- [275578](https://freesound.org/s/275578/) big bubbles on water.wav, by hinzebeat
- [288924](https://freesound.org/s/288924/) bandaging.aif, by toefur
- [319214](https://freesound.org/s/319214/) Sticks in dirt 2.wav, by worthahep88
- [319222](https://freesound.org/s/319222/) Single Rock hit Dirt.wav, by worthahep88
- [319229](https://freesound.org/s/319229/) Single Rock hit dirt 2.wav, by worthahep88
- [320353](https://freesound.org/s/320353/) Metal Ammo Box, by wchrapcynski
- [349082](https://freesound.org/s/349082/) Hiking on Soft Ground 1 - Through Mud Then Slipping, by Yoyodaman234
- [352963](https://freesound.org/s/352963/) RustlingLeaves02.wav, by Shain_T
- [361823](https://freesound.org/s/361823/) Truck Door Open and Close, by Jofae
- [369981](https://freesound.org/s/369981/) Stone dropping to ground northern87, by northern87
- [369986](https://freesound.org/s/369986/) Branches snapping northern87, by northern87
- [389636](https://freesound.org/s/389636/) Thump 1.wav, by _stubb
- [391129](https://freesound.org/s/391129/) Pill bottle open/close.wav, by Voicebox
- [392008](https://freesound.org/s/392008/) HEAVY BAG DROP DIRT.wav, by burbujafilms
- [416177](https://freesound.org/s/416177/) Bristol Colston Hall Balloon Pop.wav, by johnnyguitar01
- [441041](https://freesound.org/s/441041/) Creaking Tree in Liwa Forest, by GirlWithSoundRecorder
- [450225](https://freesound.org/s/450225/) truck pickup door open close real nice slam.flac, by kyles
- [450766](https://freesound.org/s/450766/) auto old station wagon ext door close slam sweet heavy rattle chunky various other side of car offmic duller.wav, by kyles
- [452570](https://freesound.org/s/452570/) branch breaking forest twig snap crunch.wav, by kyles
- [465299](https://freesound.org/s/465299/) Concrete Footsteps, by SoftDistortionFX
- [465697](https://freesound.org/s/465697/) Owl Hoot, by Breviceps
- [481075](https://freesound.org/s/481075/) Foley - Cotton clothes rustling - Fabric movement sound.wav, by khenshom
- [500029](https://freesound.org/s/500029/) Hitting a Metal Can, by danlucaz
- [502506](https://freesound.org/s/502506/) Small Flashlight Click on Fast.wav, by Rudmer_Rotteveel
- [504626](https://freesound.org/s/504626/) BODY FALL - V HVY - DIRT, by leonelmail
- [506293](https://freesound.org/s/506293/) Slow raindrop, by another_star
- [521587](https://freesound.org/s/521587/) Hiking Boot Footsteps on Grass, by Fission9
- [531074](https://freesound.org/s/531074/) Box of Ammo, by UnplugTheFridge
- [535870](https://freesound.org/s/535870/) Ambiance Rain Inside Car Close Roof Loop Stereo.wav, by Nox_Sound
- [536231](https://freesound.org/s/536231/) Velcro Pull 01, by Rudmer_Rotteveel
- [538870](https://freesound.org/s/538870/) Heavy breath male.WAV, by AdrianoAnjos
- [544264](https://freesound.org/s/544264/) rapping-accel.wav, by sadlyshoe
- [548384](https://freesound.org/s/548384/) Footsteps Mountain Boots Mud Mono.wav, by Nox_Sound
- [555307](https://freesound.org/s/555307/) Foley Cloth Movement Jacket 96khz.wav, by Nox_Sound
- [556002](https://freesound.org/s/556002/) Footsteps Mountain Boots Gravel Mono.wav, by Nox_Sound
- [570466](https://freesound.org/s/570466/) Coyotes of Pelham 2.wav, by Rgrgreig
- [584891](https://freesound.org/s/584891/) big log on dirt throwing.wav, by KrystianPawlowski
- [585867](https://freesound.org/s/585867/) Velcro, by SmirnoffLulo
- [591534](https://freesound.org/s/591534/) Footsteps - Exterior - various steps, stumble, stops, dirty, stony path, by TILIADESIGN
- [591873](https://freesound.org/s/591873/) Train Horn 71 (Distant, Clean).mp3, by FunWithSound
- [607910](https://freesound.org/s/607910/) Glass Bottle Breaking, by IENBA
- [662879](https://freesound.org/s/662879/) Dogs Barking in the Distance, by FiretailHorizons
- [670307](https://freesound.org/s/670307/) silent windy pine forest.wav, by bruno.auzet
- [679104](https://freesound.org/s/679104/) Walking on leaves (Brezzo di Bedero- Italy).wav, by IlMotografo
- [683102](https://freesound.org/s/683102/) water drop, by florianreichelt
- [690300](https://freesound.org/s/690300/) Flashlight Switch Click, by Ralph0o7
- [716949](https://freesound.org/s/716949/) Running on dry leaves, by AudioPapkin
- [718668](https://freesound.org/s/718668/) Wrapping cloth, by ChuckleNutsDev
- [719062](https://freesound.org/s/719062/) Forest cabin summer rain 1, by giddster
- [753925](https://freesound.org/s/753925/) Axe chopping wood, by xkeril
- [795432](https://freesound.org/s/795432/) Metal Barrel Hit, by rtyrtyrtyrtyrtyrtyrtyrty
- [797840](https://freesound.org/s/797840/) IR Small Forest (192khz 32bit float), by modusmogulus
- [827016](https://freesound.org/s/827016/) metal can hits, by SownSown
- [514683](https://freesound.org/s/514683/) morning stream 1 - close mono, by s-light
- [828795](https://freesound.org/s/828795/) Froggy Swamp at Night, by flumpytripod
- [829004](https://freesound.org/s/829004/) gusts on coniferous tree 2, by bruno.auzet
- [831630](https://freesound.org/s/831630/) Real Heartbeat (DIY Stethoscope recording), by modusmogulus
- [841145](https://freesound.org/s/841145/) Thump 4, by stewadosan
- [873248](https://freesound.org/s/873248/) WOODBrk Layered Cracking Thin Plywood Board Splinters x 7, by harrisonlace
- [95264](https://freesound.org/s/95264/) tree creak 06.wav, by Department64
- [104367](https://freesound.org/s/104367/) Squeaking Metal Closet Door in Basement 1.aif, by RutgerMuller
- [207993](https://freesound.org/s/207993/) Rusty Metal Creaking, by unfa
- [401622](https://freesound.org/s/401622/) Chain Rattling - 1, by Roxis_Boy
- [406197](https://freesound.org/s/406197/) door metal big heavy close kinda slam thud echo offmic.wav, by kyles
- [515289](https://freesound.org/s/515289/) Squeaky Metal Door, by Breviceps
- [593458](https://freesound.org/s/593458/) Chain rattling, by georgesavic
- [637583](https://freesound.org/s/637583/) gate big rusty metal door garage open heavy creak rattle.flac, by kyles
- [880543](https://freesound.org/s/880543/) Metal Door Open and Close 01 (OLD), by MalikArsYasakani

### More sounds

All from freesound.org, all released into the public domain (CC0). Cut to the parts used.

- [828793](https://freesound.org/s/828793/) angry raccoons in the woods at night
- [675401](https://freesound.org/s/675401/) alley cat fight
- [571212](https://freesound.org/people/TRP/sounds/571212/) raccoons hissing and growling, by TRP
- [811205](https://freesound.org/people/TheKingOfGeeks360/sounds/811205/) hissing cockroach, by TheKingOfGeeks360
- [176138](https://freesound.org/people/jhepkema/sounds/176138/) spray can, by jhepkema
- [872430](https://freesound.org/people/Rimmer/sounds/872430/) pill blister, by Rimmer
- [153556](https://freesound.org/people/SpliceSound/sounds/153556/) squeeze bottle, by SpliceSound
### More sounds

All from freesound.org, all released into the public domain (CC0). Some are cut or shortened.

- [553863](https://freesound.org/s/553863/) deep water footsteps, by bruno.auzet (cut to the parts used)
- [342932](https://freesound.org/s/342932/) Wading in Shallow Water, by ryansitz
- [742549](https://freesound.org/s/742549/) real mosquito, by bruno.auzet
- [813088](https://freesound.org/s/813088/) Wasp stuck in microphone windscreen, by Walking.With.Microphones
### More sounds

All from freesound.org, all released into the public domain (CC0). Some are cut or shortened.

- [566048](https://freesound.org/s/566048/) mower with failed start.wav, by Pagey1969
- [709272](https://freesound.org/s/709272/) Honda Generator Start-Up., by Skybonator
- [700151](https://freesound.org/s/700151/) pour 0, by piotrkier
- [164670](https://freesound.org/s/164670/) Lock rattle 5.wav, by deleted_user_2104797
- [862615](https://freesound.org/s/862615/) Apartment Door Old Lock Jiggling Twisting, by ChristopherJngs
- [458406](https://freesound.org/s/458406/) Unlock the door (2), by Breviceps
- [711853](https://freesound.org/s/711853/) opening_note, by dalexgray
- [447931](https://freesound.org/s/447931/) Unfold a map, by Breviceps
- [870770](https://freesound.org/s/870770/) Electrical Relays, Very Large, Close, by CHallSmith
- [645453](https://freesound.org/s/645453/) arriving home opening and closing gate 00 21.wav, by soozenextthing
- [452625](https://freesound.org/s/452625/) fluorescent light switch on off electric hum prickly close2 two starts.wav, by kyles
- [145120](https://freesound.org/s/145120/) Fluorescent lamp start 8.wav, by gilligan_itm
- [241812](https://freesound.org/s/241812/) Schluesselbund.wav, by gruenebanane
- [330635](https://freesound.org/s/330635/) Padlock Chain Lock Unlock, by leonelmail
- [485279](https://freesound.org/s/485279/) Wooden Stick Swing 1_4, by Joao_Janz
- [389690](https://freesound.org/s/389690/) Small Knife Whoosh.wav, by Shamewap

### More sounds

All from freesound.org, all released into the public domain (CC0). Some are cut or shortened.

- [867853](https://freesound.org/s/867853/) Ratites - Cassowary; Grunts, by TheKingOfGeeks360
- [867550](https://freesound.org/s/867550/) Ratites - Ostrich; Snort, Close Perspective, by TheKingOfGeeks360
- [647444](https://freesound.org/s/647444/) Angry squirrel, buzzing flies, by hedonfire
- [717582](https://freesound.org/s/717582/) 220801 Squirrel, cry call squeal, backyard, Toronto 10am, by TRP
- [740195](https://freesound.org/s/740195/) Goose Hiss, by el_boss

### More sounds

All from freesound.org, all released into the public domain (CC0). Some are cut or shortened.

- [164785](https://freesound.org/s/164785/) INT Cave Room tone.wav, by deleted_user_2104797
- [345042](https://freesound.org/s/345042/) Bang with big echo, by SamsterBirdies
- [404152](https://freesound.org/s/404152/) Bats squeak in the small cave, by Selector
- [421826](https://freesound.org/s/421826/) Dark Cave Drone, by Kinoton
- [455593](https://freesound.org/s/455593/) Bat chirp (close-up), by coelhoigor
- [476318](https://freesound.org/s/476318/) Quarry Tunnel Ambience 1, Large Splash, by ecfike
- [593888](https://freesound.org/s/593888/) MP5_Reload.wav, by coolabc
- [616757](https://freesound.org/s/616757/) MP5A3 Reload, by oneshotofficial
- [616859](https://freesound.org/s/616859/) Wing flap, flutter, carpet, fabric, foley (2012).wav, by TRP
- [655322](https://freesound.org/s/655322/) bird wings flapping.wav, by 21100495
- [693855](https://freesound.org/s/693855/) FN FNX .45 Tactical (SilencerCo Osprey).mp3, by areniporgen
- [827945](https://freesound.org/s/827945/) Springfield Armory 1911 Operator (Suppressed), by areniporgen
- [828790](https://freesound.org/s/828790/) SIG Sauer P226 (Suppressed), by areniporgen
- [843142](https://freesound.org/s/843142/) The metal nut is quickly screwed onto a long screw., by R2dxu
### More sounds

All from freesound.org, all released into the public domain (CC0). Some are cut or shortened.

- [397054](https://freesound.org/s/397054/) gorilla roar, by J0ck0
- [675431](https://freesound.org/s/675431/) gorilla cries, by craigsmith
- [367821](https://freesound.org/s/367821/) thumps used for the chest beat, by shutup_outcast

### More sounds

All from freesound.org, all released into the public domain (CC0). Some are cut or shortened.

- [630560](https://freesound.org/s/630560/) Classic Car Door Handle.wav, by mincedbeats
- [262325](https://freesound.org/s/262325/) Squeaky Car Door, by coltures
- [813533](https://freesound.org/s/813533/) Dirt drag, by C-V
- [655368](https://freesound.org/s/655368/) rock slide.wav, by 21100495
- [727827](https://freesound.org/s/727827/) Male Grunts, by abraksil
- [763026](https://freesound.org/s/763026/) Bear Angry Growl, by celldroid
- [488348](https://freesound.org/s/488348/) Lion.wav, by GJ55GB
- [69572](https://freesound.org/s/69572/) Lion roaring, by Bidone
- [616622](https://freesound.org/s/616622/) 120827 Raccoon, bark, screech, yelp, squeal, backyard, Toronto, by TRP
- [570989](https://freesound.org/s/570989/) 180530 Raccoons, scream growl bark whine, falls out of tree 2am Toronto, by TRP

### Lettering and libraries

- Overpass, by the Overpass Project Authors, SIL Open Font License 1.1 (`assets/fonts/Overpass-OFL.txt`).
- Nothing You Could Do and Cedarville Cursive, by Kimberly Geswein, and Reenie Beanie, by James Grieshaber, SIL Open Font License 1.1, and Special Elite, by Astigmatic, Apache License 2.0. Each licence is in `assets/fonts/`.
- three.js, MIT License.
