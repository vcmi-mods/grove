# Grove – Player Guide

**Version 1.38 (RC1) | VCMI 1.8.0 or later**

Grove town (Trith edition) is a neutral, swamp-native faction. This release restores selected mechanics from the classic WoG/ERA Grove while preserving the identity of the VCMI port. Its army combines affordable infantry, ranged control, flying druids, basilisks, spiders and a three-stage dragon line.

## Installation and optional features

Extract the `Grove` directory into your VCMI Mods directory, so that `Mods/Grove/mod.json` is present. Enable Grove in the VCMI launcher. Replace an older installation rather than keeping two copies of the town. For this release candidate, start a new game; compatibility with older saves has not been verified.

| Submod | Purpose |
|---|---|
| Additional bonuses icons | Optional graphical representation of creature abilities. |
| Grove Adventure Objects | Six classic adventure map objects. Disabled by default; enable before generating a new map. |
| HotA Balance Compatibility | Adjusts five creature/war-machine specialties and Jabress’s Weakness when HotA’s Game Balance – Heroes module is active. |
| HotA First Aid Compatibility | Updates Vlos’s specialty description when HotA’s First Aid skill module is active. |
| WoG Creatures Compatibility | Adds five transformation rules if Grove Adventure Objects and WoG Creatures are active. |
| WoG Level 8 Units Compatibility | Adds three transformation rules if Grove Adventure Objects and WoG Level 8 Units are active. |

The compatibility modules have their own dependencies. Grove does not require HotA or WoG. Stack Experience definitions are included in the town itself and become relevant when the engine's Stack Experience feature is enabled. English, Polish, French, German, Russian and Chinese texts are included.

## Army and recruitment

Base weekly growth excludes fortification, horde and Grail bonuses. The listed gold and crystal costs are per creature, not upgrade fees.

| Tier | Basic creature (cost) | Upgraded creature (cost) | Base growth |
|---|---|---|---:|
| 1 | Faun (60 gold) | Armed Faun (70 gold) | 12 |
| 2 | Moon Hunter (120) | Moon Slayer (160) | 7 |
| 3 | Grove Guard (240) | Grove Keeper (300) | 7 |
| 4 | Night Druid (450) | Elder Druid (600) | 4 |
| 5 | Basilisk Rider (500) | Basilisk Champion (600) | 3 |
| 6 | Spider Princess (720) | Spider Queen (820) | 2 |
| 7 | Quartz Dragon (2500 + 1 crystal) | Amethyst Dragon (3500 + 2 crystals), then Saphire Dragon (7000 + 3 crystals) | 1 |

Treebeards are additional troops associated with the Altar of Summoning. They can paralyze opponents. Night Falcons are special war machines, not part of the seven-tier dwelling production.

### Battlefield roles

- Fauns provide inexpensive frontline numbers. Moon Hunters are flexible ranged/melee troops; their initial ammunition is limited. Moon Slayers have poisonous attacks.
- Grove Guards fire twice and dispel helpful spells before ranged attacks. Grove Keepers dispense with the melee penalty and can inflict Weakness.
- Night and Elder Druids fly and can petrify enemies; Elder Druids can also inflict Slow.
- Basilisk Riders reduce enemy Defence; Champions also resist melee damage and possess Death Stare.
- Spider Princesses are ranged troops; Spider Queens add poisonous attacks.
- Quartz and Amethyst Dragons resist spell damage and prevent retaliation. Saphire Dragons are the expensive final upgrade with strong spell damage resistance.
- The Night Falcon costs 2500 gold, has 250 HP, 24 shots, 10–15 base damage and a 20% chance to paralyze on ranged attacks. Unlike a standard Ballista, it does not gain the usual attack-based damage scaling or standard Artillery bonuses.

Consult the in-game creature encyclopedia for ability descriptions.

## Veteran training (Stack Experience)

Basic units now gain additional rank-based abilities, making experienced unupgraded stacks useful even when an upgrade is available. Existing upgraded-unit rank bonuses have been retained.

| Basic creature | Additional veteran benefit |
|---|---|
| Faun | +1 Luck at rank 5. |
| Moon Hunter | Ammunition increases with rank, from 2 at rank 0 to 8 at rank 10 before other bonuses. |
| Grove Guard | Ranged physical damage reduction: 5/10/15/20% at ranks 4/6/8/10. |
| Night Druid | Magic resistance: 5/10/15/20% at ranks 3/5/7/9. |
| Basilisk Rider | One additional retaliation per round from rank 6. |
| Spider Princess | No distance penalty on ranged attacks from rank 7; other penalties remain. |
| Quartz Dragon | Melee physical damage reduction: 5/10/15% at ranks 4/7/9. |

**Deflect:** Moon Hunters and Moon Slayers have a 25% chance to reduce incoming physical damage by 6% per experience rank. At rank 10, a successful Deflect reduces the damage by 60%. It does not reflect damage to the attacker.

Upgrading a veteran stack retains 75% of its accumulated experience, so a high-rank basic unit may be more useful than a newly upgraded one. Check the stack's current abilities before upgrading.

## Town development

| Building | Effect |
|---|---|
| Moonwells | +6 Fauns or Armed Fauns per week. |
| Resource Silo | +1 wood and +1 ore per day. |
| Altar of Summoning | Requires Citadel and Witching Hollow (tier 5 dwelling). Costs 5000 gold, 5 ore and 1 gem. A visiting hero may claim 3–6 free Treebeards once per week; unclaimed rewards do not accumulate. +2 Defence during a siege. |
| Elder Elm | Requires the Tavern, Fort, Town Hall and Altar of Summoning. +1 Defence to each visiting hero. Automatically unlocks Mage Guild levels 4 and 5 once level 3 is built. |
| Pillars of Magic | Additional spells in the Mage Guild. |
| Guardian of Night (Grail) | +5000 gold per day, +50% weekly creature growth and +10 Attack/Defence when defending the town. At siege start, summons one temporary Faerie Dragon per point of the defending hero's Spell Power; requires a defending hero for the summons. |

Invest in early dwellings and Moonwells to support exploration. The Altar is a valuable mid-game target, but competes with income buildings. The last dragon upgrade is deliberately expensive in gold and crystals; Amethyst Dragons are a practical intermediate goal.

## Heroes

Grove has 17 regular heroes and one special campaign/scenario hero. Jabress is restored to the regular roster.

| Hero | Specialty |
|---|---|
| Artehel | Treebeards: +1 Speed, Attack and Defence scaling. |
| Jabress | Improved Weakness against lower-tier creatures. |
| Kyorlin | Night and Elder Druids: +1 Speed, Attack and Defence scaling. |
| Malla | Starts with 10–20 Fauns; 88% chance of a Night Falcon, 25% chance of an Ammo Cart. Starts with Basic Archery, Ballistics and Artillery. |
| Mrimm | Logistics specialty. |
| Olath | +1 crystal per day. |
| Phindara | Basilisk Riders and Champions: +1 Speed, Attack and Defence scaling. |
| Sargh | +1 wood and +1 ore per day. |
| Shebali | Moon Hunters and Slayers: +1 Speed, Attack and Defence scaling. |
| Sithyrr | Ballista Attack and Defence scaling. |
| Ssin | Sorcery specialty. |
| Suliss | Knows all first-level spells. |
| Tuidhana | +1 Speed for all troops in her army; standard starting army. |
| Ultrin | Armorer specialty. |
| Velkyn | At the start of each day, hides surrounding tiles from enemies within a radius of five. |
| Velve | +1 damage to all creatures in the army. Particularly effective with low-tier troops. |
| Vlos | First Aid specialty. |
| Wanre | Campaign/scenario hero; summons temporary Treebeards at battle start. |

### Specialty scaling

The following percentage bonuses are applied to base Attack and Defence for each completed group of hero levels, according to the tested VCMI build. Creature specialists also grant +1 Speed to their designated troops.

| Specialist | Levels per step | Standard | HotA Balance |
|---|---:|---:|---:|
| Shebali | 2 | 5% | 20% |
| Kyorlin | 4 | 5% | 20% |
| Phindara | 5 | 5% | 20% |
| Artehel | 6 | 5% | 20% |
| Sithyrr (Ballista) | 5 | 5% | 30% |

Secondary skill specialists retain their 5% per hero level scaling and automatically amplify the active skill effects. With HotA Balance – Heroes, Jabress’s Weakness gains an additional Attack reduction of 4 for tiers 1–2, 6 for tiers 3–4, 8 for tiers 5–6 and 10 for tier 7. With HotA First Aid, Vlos instead amplifies the bonus Health granted by the First Aid Tent; the compatibility module updates his description without replacing his native specialty.

### Wanre

Wanre is not available in the default tavern or random-map hero pool. Map and campaign authors may explicitly enable or place him. At the start of combat, he summons two Treebeards per hero level, with an equal chance to summon an additional one third (rounded down). At level 10 this means 20 or 26 Treebeards. Summoned troops disappear after combat. His historical specialty has deliberately not been weakened.

## Classic adventure objects (optional)

### Elemental Crystals

The four crystals (Earth, Fire, Water and Air) each grant five corresponding Elementals, +1 Spell Power, +1 Knowledge and 25 spell points. A hero without a spell book receives one. The matching fifth-level summoning spell is taught when Wisdom permits it. The crystal disappears after successful collection; if the army cannot accommodate the Elementals, the reward is not partially granted and the object remains.

### Drink of Magic and Water of Life

Each object automatically transforms all eligible stacks when used. Stack sizes remain unchanged and transformed stacks retain 75% of their experience; other stacks are unaffected. If no eligible troops are present, the object remains. Successful use consumes the object. Prepare your army before visiting; the transformation is not a per-stack selection.

| Drink of Magic: source | Result |
|---|---|
| Archer | Marksman |
| Wood Elf / Grand Elf | Sharpshooter |
| Mage / Arch Mage | Enchanter |
| Gog | Magog |
| Lich | Power Lich |
| Beholder | Evil Eye |
| Medusa | Medusa Queen |
| Orc | Orc Chieftain |
| Cyclops | Cyclops King |
| Moon Hunter | Moon Slayer |
| Grove Guard | Grove Keeper |
| Spider Princess | Spider Queen |
| Water Elemental | Ice Elemental |
| Air Elemental | Storm Elemental |
| Monk / Zealot | War Zealot (WoG Creatures) |
| Gremlin / Master Gremlin | Santa Gremlin (WoG Creatures) |
| Giant / Titan | Lord of Thunder (WoG Level 8 Units) |

| Water of Life: source | Result |
|---|---|
| Skeleton / Skeleton Warrior | Pikeman / Halberdier |
| Walking Dead / Zombie | Archer / Marksman |
| Wight / Wraith | Rogue |
| Vampire / Vampire Lord | Monk / Zealot |
| Lich / Power Lich | Mage / Arch Mage |
| Black Knight / Dread Knight | Cavalier / Champion |
| Bone Dragon / Ghost Dragon | Green Dragon / Gold Dragon |
| Mummy | Mage |
| Dracolich | Black Dragon (WoG Creatures) |
| Blood Dragon | Diamond Dragon (WoG Level 8 Units) |

Without WoG there are 31 source-to-target rules. With both relevant WoG modules there are 39. The random map generator limits each object type to one per map and one per zone; appearance is not guaranteed. These objects are deliberately rare.

## Release candidate notes

This version restores selected classic mechanics, not the complete ERA scripting system. Some historical specialties and buildings retain VCMI alternatives where their original adventure-map scripts could not be reproduced reliably. The Altar uses a weekly claim rather than accumulated rewards. The Pillars remain a library. Crystal spell learning follows Wisdom requirements.

Headless regression was performed on the pinned VCMI 1.8 development build. An intermittent random-map generation crash was observed during parallel test runs; subsequent individual runs passed, but the cause remains unresolved. Full graphical rendering, full combined HotA/WoG installations, multiplayer, existing saves and actual campaigns have not yet been validated. Please report reproducible problems with your engine version, enabled mods, map/template, seed when available, and logs.
