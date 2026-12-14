// ==============================================================================
// Final Project RSBP 2026 - Pasangan Model C (Neo4j Cypher)
// Bagian 1: Constraint & Pembuatan Seluruh Node (:Class dan :Individual)
// Bagian 2: Seluruh Relationship Antar Node (:IS_A, :INSTANCE_OF, dsb.)
// ==============================================================================
// Total: 23 :Class + 83 :Individual = 106 node (189 label, 113 atribut SET),
//        lengkap dengan seluruh relasi, 100% konsisten dengan teyvat_kg.cypher
//        dan teyvat_kb.pl, idempoten MERGE.
// Catatan: Aktifkan "Enable multi statement query editor" di Neo4j Browser jika
// ingin menjalankan seluruh skrip sekaligus, atau jalankan blok Constraint
// terlebih dahulu lalu blok MERGE.
// ==============================================================================

// ------------------------------------------------------------------------------
// 1. CONSTRAINT KEUNIKAN NAMA
// ------------------------------------------------------------------------------
CREATE CONSTRAINT class_name_unique IF NOT EXISTS
FOR (c:Class) REQUIRE c.name IS UNIQUE;

CREATE CONSTRAINT individual_name_unique IF NOT EXISTS
FOR (i:Individual) REQUIRE i.name IS UNIQUE;

// ------------------------------------------------------------------------------
// 2. NODE KELAS (:Class) — 23 Kelas
// ------------------------------------------------------------------------------
MERGE (c_entity:Class {name: 'entity'}) SET c_entity.display_name = 'Entity'
MERGE (c_char:Class {name: 'character'}) SET c_char.display_name = 'Character', c_char.default_needs_vision = true
MERGE (c_region:Class {name: 'region'}) SET c_region.display_name = 'Region'
MERGE (c_faction:Class {name: 'faction'}) SET c_faction.display_name = 'Faction'
MERGE (c_element:Class {name: 'element'}) SET c_element.display_name = 'Element'
MERGE (c_power:Class {name: 'power_source'}) SET c_power.display_name = 'Power Source'

MERGE (c_nation:Class {name: 'seven_nation'}) SET c_nation.display_name = 'Seven Nation'
MERGE (c_auto:Class {name: 'autonomous_region'}) SET c_auto.display_name = 'Autonomous Region'
MERGE (c_realm:Class {name: 'outer_realm'}) SET c_realm.display_name = 'Outer Realm'

MERGE (c_divine:Class {name: 'divine_being'}) SET c_divine.display_name = 'Divine Being'
MERGE (c_mortal:Class {name: 'mortal'}) SET c_mortal.display_name = 'Mortal'
MERGE (c_outlander:Class {name: 'outlander'}) SET c_outlander.display_name = 'Outlander', c_outlander.exempt_from_vision = true

MERGE (c_archon:Class {name: 'archon'}) SET c_archon.display_name = 'Archon', c_archon.exempt_from_vision = true
MERGE (c_shade:Class {name: 'shade'}) SET c_shade.display_name = 'Shade', c_shade.exempt_from_vision = true
MERGE (c_moon:Class {name: 'moon_goddess'}) SET c_moon.display_name = 'Moon Goddess', c_moon.exempt_from_vision = true
MERGE (c_sovereign:Class {name: 'dragon_sovereign'}) SET c_sovereign.display_name = 'Dragon Sovereign', c_sovereign.exempt_from_vision = true
MERGE (c_angel:Class {name: 'angel'}) SET c_angel.display_name = 'Angel', c_angel.exempt_from_vision = true
MERGE (c_adeptus:Class {name: 'adeptus'}) SET c_adeptus.display_name = 'Adeptus'

MERGE (c_harbinger:Class {name: 'fatui_harbinger'}) SET c_harbinger.display_name = 'Fatui Harbinger'
MERGE (c_knight:Class {name: 'knight'}) SET c_knight.display_name = 'Knight'
MERGE (c_qixing:Class {name: 'qixing_member'}) SET c_qixing.display_name = 'Qixing Member'
MERGE (c_scholar:Class {name: 'scholar_official'}) SET c_scholar.display_name = 'Scholar Official'
MERGE (c_natlan_hero:Class {name: 'natlan_hero'}) SET c_natlan_hero.display_name = 'Natlan Hero'

// ------------------------------------------------------------------------------
// 3. NODE INDIVIDU NON-KARAKTER (:Individual) — 38 Individu
// ------------------------------------------------------------------------------

// --- Regions (10): 7 Nations + Nod-Krai + Celestia + Khaenri'ah ---
MERGE (r_mond:Individual:Region {name: 'mondstadt'}) SET r_mond.display_name = 'Mondstadt'
MERGE (r_liyue:Individual:Region {name: 'liyue'}) SET r_liyue.display_name = 'Liyue'
MERGE (r_inazuma:Individual:Region {name: 'inazuma'}) SET r_inazuma.display_name = 'Inazuma'
MERGE (r_sumeru:Individual:Region {name: 'sumeru'}) SET r_sumeru.display_name = 'Sumeru'
MERGE (r_fontaine:Individual:Region {name: 'fontaine'}) SET r_fontaine.display_name = 'Fontaine'
MERGE (r_natlan:Individual:Region {name: 'natlan'}) SET r_natlan.display_name = 'Natlan'
MERGE (r_snezhnaya:Individual:Region {name: 'snezhnaya'}) SET r_snezhnaya.display_name = 'Snezhnaya'
MERGE (r_nodkrai:Individual:Region {name: 'nod_krai'}) SET r_nodkrai.display_name = 'Nod-Krai'
MERGE (r_celestia:Individual:Region {name: 'celestia'}) SET r_celestia.display_name = 'Celestia'
MERGE (r_khaenriah:Individual:Region {name: 'khaenriah'}) SET r_khaenriah.display_name = 'Khaenriah'

// --- Factions (12) ---
MERGE (f_kof:Individual:Faction {name: 'knights_of_favonius'}) SET f_kof.display_name = 'Knights of Favonius'
MERGE (f_hex:Individual:Faction {name: 'hexenzirkel'}) SET f_hex.display_name = 'Hexenzirkel'
MERGE (f_qixing:Individual:Faction {name: 'liyue_qixing'}) SET f_qixing.display_name = 'Liyue Qixing'
MERGE (f_shogunate:Individual:Faction {name: 'inazuma_shogunate'}) SET f_shogunate.display_name = 'Inazuma Shogunate'
MERGE (f_akademiya:Individual:Faction {name: 'sumeru_akademiya'}) SET f_akademiya.display_name = 'Sumeru Akademiya'
MERGE (f_court:Individual:Faction {name: 'court_of_fontaine'}) SET f_court.display_name = 'Court of Fontaine'
MERGE (f_natlan:Individual:Faction {name: 'natlan_tribes'}) SET f_natlan.display_name = 'Natlan Six Tribes'
MERGE (f_frostmoon:Individual:Faction {name: 'frostmoon_scions'}) SET f_frostmoon.display_name = 'Frostmoon Scions'
MERGE (f_light:Individual:Faction {name: 'lightkeepers'}) SET f_light.display_name = 'Lightkeepers'
MERGE (f_fatui:Individual:Faction {name: 'fatui'}) SET f_fatui.display_name = 'Fatui'
MERGE (f_celestia:Individual:Faction {name: 'celestia_order'}) SET f_celestia.display_name = 'Celestia Order'
MERGE (f_sinners:Individual:Faction {name: 'five_sinners'}) SET f_sinners.display_name = 'Five Sinners'

// --- Elements (7) ---
MERGE (e_anemo:Individual:Element {name: 'anemo'}) SET e_anemo.display_name = 'Anemo'
MERGE (e_geo:Individual:Element {name: 'geo'}) SET e_geo.display_name = 'Geo'
MERGE (e_electro:Individual:Element {name: 'electro'}) SET e_electro.display_name = 'Electro'
MERGE (e_dendro:Individual:Element {name: 'dendro'}) SET e_dendro.display_name = 'Dendro'
MERGE (e_hydro:Individual:Element {name: 'hydro'}) SET e_hydro.display_name = 'Hydro'
MERGE (e_pyro:Individual:Element {name: 'pyro'}) SET e_pyro.display_name = 'Pyro'
MERGE (e_cryo:Individual:Element {name: 'cryo'}) SET e_cryo.display_name = 'Cryo'

// --- Power Sources (9) ---
MERGE (p_vision:Individual:PowerSource {name: 'vision'}) SET p_vision.display_name = 'Vision'
MERGE (p_gnosis:Individual:PowerSource {name: 'gnosis'}) SET p_gnosis.display_name = 'Gnosis'
MERGE (p_delusion:Individual:PowerSource {name: 'delusion'}) SET p_delusion.display_name = 'Delusion'
MERGE (p_sovereign:Individual:PowerSource {name: 'sovereign_authority'}) SET p_sovereign.display_name = 'Sovereign Authority'
MERGE (p_outlander:Individual:PowerSource {name: 'outlander_power'}) SET p_outlander.display_name = 'Outlander Power'
MERGE (p_phlogiston:Individual:PowerSource {name: 'phlogiston'}) SET p_phlogiston.display_name = 'Phlogiston'
MERGE (p_kuuvahki:Individual:PowerSource {name: 'kuuvahki'}) SET p_kuuvahki.display_name = 'Kuuvahki'
MERGE (p_shade:Individual:PowerSource {name: 'shade_authority'}) SET p_shade.display_name = 'Shade Authority'
MERGE (p_abyss:Individual:PowerSource {name: 'abyssal_power'}) SET p_abyss.display_name = 'Abyssal Power'

// ------------------------------------------------------------------------------
// 4. NODE INDIVIDU KARAKTER (:Individual:Character) — 45 Karakter Lintas 10 Region
// ------------------------------------------------------------------------------

// --- Mondstadt (6) ---
MERGE (ch_venti:Individual:Character {name: 'venti'}) SET ch_venti.display_name = 'Venti'
MERGE (ch_varka:Individual:Character {name: 'varka'}) SET ch_varka.display_name = 'Varka'
MERGE (ch_jean:Individual:Character {name: 'jean'}) SET ch_jean.display_name = 'Jean'
MERGE (ch_kaeya:Individual:Character {name: 'kaeya'}) SET ch_kaeya.display_name = 'Kaeya'
MERGE (ch_klee:Individual:Character {name: 'klee'}) SET ch_klee.display_name = 'Klee'
MERGE (ch_diluc:Individual:Character {name: 'diluc'}) SET ch_diluc.display_name = 'Diluc'

// --- Liyue (4) ---
MERGE (ch_zhongli:Individual:Character {name: 'zhongli'}) SET ch_zhongli.display_name = 'Zhongli'
MERGE (ch_ningguang:Individual:Character {name: 'ningguang'}) SET ch_ningguang.display_name = 'Ningguang'
MERGE (ch_ganyu:Individual:Character {name: 'ganyu'}) SET ch_ganyu.display_name = 'Ganyu'
MERGE (ch_xiao:Individual:Character {name: 'xiao'}) SET ch_xiao.display_name = 'Xiao'

// --- Inazuma (4) ---
MERGE (ch_raiden:Individual:Character {name: 'raiden_shogun'}) SET ch_raiden.display_name = 'Raiden Shogun'
MERGE (ch_yae:Individual:Character {name: 'yae_miko'}) SET ch_yae.display_name = 'Yae Miko'
MERGE (ch_sara:Individual:Character {name: 'kujou_sara'}) SET ch_sara.display_name = 'Kujou Sara'
MERGE (ch_kazuha:Individual:Character {name: 'kazuha'}) SET ch_kazuha.display_name = 'Kaedehara Kazuha'

// --- Sumeru (4) ---
MERGE (ch_nahida:Individual:Character {name: 'nahida'}) SET ch_nahida.display_name = 'Nahida'
MERGE (ch_alhaitham:Individual:Character {name: 'alhaitham'}) SET ch_alhaitham.display_name = 'Alhaitham'
MERGE (ch_cyno:Individual:Character {name: 'cyno'}) SET ch_cyno.display_name = 'Cyno'
MERGE (ch_wanderer:Individual:Character {name: 'wanderer'}) SET ch_wanderer.display_name = 'Wanderer'

// --- Fontaine (3) ---
MERGE (ch_neuv:Individual:Character {name: 'neuvillette'}) SET ch_neuv.display_name = 'Neuvillette'
MERGE (ch_furina:Individual:Character {name: 'furina'}) SET ch_furina.display_name = 'Furina'
MERGE (ch_clorinde:Individual:Character {name: 'clorinde'}) SET ch_clorinde.display_name = 'Clorinde'

// --- Natlan (5) ---
MERGE (ch_mavuika:Individual:Character {name: 'mavuika'}) SET ch_mavuika.display_name = 'Mavuika'
MERGE (ch_xilonen:Individual:Character {name: 'xilonen'}) SET ch_xilonen.display_name = 'Xilonen'
MERGE (ch_mualani:Individual:Character {name: 'mualani'}) SET ch_mualani.display_name = 'Mualani'
MERGE (ch_kinich:Individual:Character {name: 'kinich'}) SET ch_kinich.display_name = 'Kinich'
MERGE (ch_yohual:Individual:Character {name: 'yohualtecuhtin'}) SET ch_yohual.display_name = 'Yohualtecuhtin'

// --- Nod-Krai (3) ---
MERGE (ch_columbina:Individual:Character {name: 'columbina'}) SET ch_columbina.display_name = 'Columbina'
MERGE (ch_lauma:Individual:Character {name: 'lauma'}) SET ch_lauma.display_name = 'Lauma'
MERGE (ch_flins:Individual:Character {name: 'flins'}) SET ch_flins.display_name = 'Flins'

// --- Snezhnaya / Fatui (8) ---
MERGE (ch_tsaritsa:Individual:Character {name: 'tsaritsa'}) SET ch_tsaritsa.display_name = 'Tsaritsa'
MERGE (ch_pierro:Individual:Character {name: 'pierro'}) SET ch_pierro.display_name = 'Pierro'
MERGE (ch_capitano:Individual:Character {name: 'capitano'}) SET ch_capitano.display_name = 'Il Capitano'
MERGE (ch_tartaglia:Individual:Character {name: 'tartaglia'}) SET ch_tartaglia.display_name = 'Tartaglia'
MERGE (ch_arlecchino:Individual:Character {name: 'arlecchino'}) SET ch_arlecchino.display_name = 'Arlecchino'
MERGE (ch_sandrone:Individual:Character {name: 'sandrone'}) SET ch_sandrone.display_name = 'Sandrone'
MERGE (ch_dottore:Individual:Character {name: 'dottore'}) SET ch_dottore.display_name = 'Il Dottore'
MERGE (ch_signora:Individual:Character {name: 'signora'}) SET ch_signora.display_name = 'La Signora'

// --- Celestia (6) ---
MERGE (ch_phanes:Individual:Character {name: 'phanes'}) SET ch_phanes.display_name = 'Phanes'
MERGE (ch_istaroth:Individual:Character {name: 'istaroth'}) SET ch_istaroth.display_name = 'Istaroth'
MERGE (ch_ronova:Individual:Character {name: 'ronova'}) SET ch_ronova.display_name = 'Ronova'
MERGE (ch_rhine:Individual:Character {name: 'rhinedottir'}) SET ch_rhine.display_name = 'Rhinedottir'
MERGE (ch_asmoday:Individual:Character {name: 'asmoday'}) SET ch_asmoday.display_name = 'Asmoday'
MERGE (ch_nicole:Individual:Character {name: 'nicole_reeyn'}) SET ch_nicole.display_name = 'Nicole Reeyn'

// --- Khaenri'ah (1) ---
MERGE (ch_rerir:Individual:Character {name: 'rerir'}) SET ch_rerir.display_name = 'Rerir'

// --- Outlander (1) ---
MERGE (ch_traveler:Individual:Character {name: 'traveler'}) SET ch_traveler.display_name = 'Traveler'

// ------------------------------------------------------------------------------
// 5. RELASI HIERARKI KELAS (:IS_A)
// ------------------------------------------------------------------------------
MERGE (c_char)-[:IS_A]->(c_entity)
MERGE (c_region)-[:IS_A]->(c_entity)
MERGE (c_faction)-[:IS_A]->(c_entity)
MERGE (c_element)-[:IS_A]->(c_entity)
MERGE (c_power)-[:IS_A]->(c_entity)

MERGE (c_nation)-[:IS_A]->(c_region)
MERGE (c_auto)-[:IS_A]->(c_region)
MERGE (c_realm)-[:IS_A]->(c_region)

MERGE (c_divine)-[:IS_A]->(c_char)
MERGE (c_mortal)-[:IS_A]->(c_char)
MERGE (c_outlander)-[:IS_A]->(c_char)

MERGE (c_archon)-[:IS_A]->(c_divine)
MERGE (c_shade)-[:IS_A]->(c_divine)
MERGE (c_moon)-[:IS_A]->(c_divine)
MERGE (c_sovereign)-[:IS_A]->(c_divine)
MERGE (c_angel)-[:IS_A]->(c_divine)
MERGE (c_adeptus)-[:IS_A]->(c_divine)

MERGE (c_harbinger)-[:IS_A]->(c_mortal)
MERGE (c_knight)-[:IS_A]->(c_mortal)
MERGE (c_qixing)-[:IS_A]->(c_mortal)
MERGE (c_scholar)-[:IS_A]->(c_mortal)
MERGE (c_natlan_hero)-[:IS_A]->(c_mortal)

// ------------------------------------------------------------------------------
// 6. RELASI INDIVIDU NON-KARAKTER
// ------------------------------------------------------------------------------

// --- Regions (:INSTANCE_OF & :CONNECTED_TO) ---
MERGE (r_mond)-[:INSTANCE_OF]->(c_nation)
MERGE (r_liyue)-[:INSTANCE_OF]->(c_nation)
MERGE (r_inazuma)-[:INSTANCE_OF]->(c_nation)
MERGE (r_sumeru)-[:INSTANCE_OF]->(c_nation)
MERGE (r_fontaine)-[:INSTANCE_OF]->(c_nation)
MERGE (r_natlan)-[:INSTANCE_OF]->(c_nation)
MERGE (r_snezhnaya)-[:INSTANCE_OF]->(c_nation)
MERGE (r_nodkrai)-[:INSTANCE_OF]->(c_auto)
MERGE (r_celestia)-[:INSTANCE_OF]->(c_realm)
MERGE (r_khaenriah)-[:INSTANCE_OF]->(c_realm)

MERGE (r_mond)-[:CONNECTED_TO]->(r_liyue)
MERGE (r_mond)-[:CONNECTED_TO]->(r_snezhnaya)
MERGE (r_mond)-[:CONNECTED_TO]->(r_nodkrai)
MERGE (r_mond)-[:CONNECTED_TO]->(r_celestia)
MERGE (r_liyue)-[:CONNECTED_TO]->(r_inazuma)
MERGE (r_liyue)-[:CONNECTED_TO]->(r_sumeru)
MERGE (r_inazuma)-[:CONNECTED_TO]->(r_sumeru)
MERGE (r_sumeru)-[:CONNECTED_TO]->(r_fontaine)
MERGE (r_sumeru)-[:CONNECTED_TO]->(r_natlan)
MERGE (r_sumeru)-[:CONNECTED_TO]->(r_khaenriah)
MERGE (r_fontaine)-[:CONNECTED_TO]->(r_natlan)
MERGE (r_fontaine)-[:CONNECTED_TO]->(r_snezhnaya)
MERGE (r_natlan)-[:CONNECTED_TO]->(r_nodkrai)
MERGE (r_natlan)-[:CONNECTED_TO]->(r_celestia)
MERGE (r_nodkrai)-[:CONNECTED_TO]->(r_snezhnaya)
MERGE (r_nodkrai)-[:CONNECTED_TO]->(r_khaenriah)
MERGE (r_snezhnaya)-[:CONNECTED_TO]->(r_celestia)

// --- Factions (:INSTANCE_OF & :BASED_IN) ---
MERGE (f_kof)-[:INSTANCE_OF]->(c_faction)
MERGE (f_hex)-[:INSTANCE_OF]->(c_faction)
MERGE (f_qixing)-[:INSTANCE_OF]->(c_faction)
MERGE (f_shogunate)-[:INSTANCE_OF]->(c_faction)
MERGE (f_akademiya)-[:INSTANCE_OF]->(c_faction)
MERGE (f_court)-[:INSTANCE_OF]->(c_faction)
MERGE (f_natlan)-[:INSTANCE_OF]->(c_faction)
MERGE (f_frostmoon)-[:INSTANCE_OF]->(c_faction)
MERGE (f_light)-[:INSTANCE_OF]->(c_faction)
MERGE (f_fatui)-[:INSTANCE_OF]->(c_faction)
MERGE (f_celestia)-[:INSTANCE_OF]->(c_faction)
MERGE (f_sinners)-[:INSTANCE_OF]->(c_faction)

MERGE (f_kof)-[:BASED_IN]->(r_mond)
MERGE (f_hex)-[:BASED_IN]->(r_mond)
MERGE (f_qixing)-[:BASED_IN]->(r_liyue)
MERGE (f_shogunate)-[:BASED_IN]->(r_inazuma)
MERGE (f_akademiya)-[:BASED_IN]->(r_sumeru)
MERGE (f_court)-[:BASED_IN]->(r_fontaine)
MERGE (f_natlan)-[:BASED_IN]->(r_natlan)
MERGE (f_frostmoon)-[:BASED_IN]->(r_nodkrai)
MERGE (f_light)-[:BASED_IN]->(r_nodkrai)
MERGE (f_fatui)-[:BASED_IN]->(r_snezhnaya)
MERGE (f_celestia)-[:BASED_IN]->(r_celestia)
MERGE (f_sinners)-[:BASED_IN]->(r_khaenriah)

// --- Elements (:INSTANCE_OF & :REACTS_WITH) ---
MERGE (e_anemo)-[:INSTANCE_OF]->(c_element)
MERGE (e_geo)-[:INSTANCE_OF]->(c_element)
MERGE (e_electro)-[:INSTANCE_OF]->(c_element)
MERGE (e_dendro)-[:INSTANCE_OF]->(c_element)
MERGE (e_hydro)-[:INSTANCE_OF]->(c_element)
MERGE (e_pyro)-[:INSTANCE_OF]->(c_element)
MERGE (e_cryo)-[:INSTANCE_OF]->(c_element)

MERGE (e_pyro)-[:REACTS_WITH {reaction: 'vaporize'}]->(e_hydro)
MERGE (e_pyro)-[:REACTS_WITH {reaction: 'melt'}]->(e_cryo)
MERGE (e_pyro)-[:REACTS_WITH {reaction: 'overloaded'}]->(e_electro)
MERGE (e_pyro)-[:REACTS_WITH {reaction: 'burning'}]->(e_dendro)
MERGE (e_hydro)-[:REACTS_WITH {reaction: 'frozen'}]->(e_cryo)
MERGE (e_hydro)-[:REACTS_WITH {reaction: 'electro_charged'}]->(e_electro)
MERGE (e_hydro)-[:REACTS_WITH {reaction: 'bloom'}]->(e_dendro)
MERGE (e_electro)-[:REACTS_WITH {reaction: 'quicken'}]->(e_dendro)
MERGE (e_electro)-[:REACTS_WITH {reaction: 'superconduct'}]->(e_cryo)
MERGE (e_anemo)-[:REACTS_WITH {reaction: 'swirl'}]->(e_pyro)
MERGE (e_anemo)-[:REACTS_WITH {reaction: 'swirl'}]->(e_hydro)
MERGE (e_anemo)-[:REACTS_WITH {reaction: 'swirl'}]->(e_electro)
MERGE (e_anemo)-[:REACTS_WITH {reaction: 'swirl'}]->(e_cryo)
MERGE (e_geo)-[:REACTS_WITH {reaction: 'crystallize'}]->(e_pyro)
MERGE (e_geo)-[:REACTS_WITH {reaction: 'crystallize'}]->(e_hydro)
MERGE (e_geo)-[:REACTS_WITH {reaction: 'crystallize'}]->(e_electro)
MERGE (e_geo)-[:REACTS_WITH {reaction: 'crystallize'}]->(e_cryo)

// --- Power Sources (:INSTANCE_OF) ---
MERGE (p_vision)-[:INSTANCE_OF]->(c_power)
MERGE (p_gnosis)-[:INSTANCE_OF]->(c_power)
MERGE (p_delusion)-[:INSTANCE_OF]->(c_power)
MERGE (p_sovereign)-[:INSTANCE_OF]->(c_power)
MERGE (p_outlander)-[:INSTANCE_OF]->(c_power)
MERGE (p_phlogiston)-[:INSTANCE_OF]->(c_power)
MERGE (p_kuuvahki)-[:INSTANCE_OF]->(c_power)
MERGE (p_shade)-[:INSTANCE_OF]->(c_power)
MERGE (p_abyss)-[:INSTANCE_OF]->(c_power)

// ------------------------------------------------------------------------------
// 7. RELASI INDIVIDU KARAKTER
// ------------------------------------------------------------------------------

// --- Mondstadt (6) ---
MERGE (ch_venti)-[:INSTANCE_OF]->(c_archon)
MERGE (ch_venti)-[:FROM_REGION]->(r_mond)
MERGE (ch_venti)-[:WIELDS_ELEMENT]->(e_anemo)
MERGE (ch_venti)-[:USES_POWER_SOURCE]->(p_gnosis)

MERGE (ch_varka)-[:INSTANCE_OF]->(c_knight)
MERGE (ch_varka)-[:FROM_REGION]->(r_mond)
MERGE (ch_varka)-[:BELONGS_TO]->(f_kof)

MERGE (ch_jean)-[:INSTANCE_OF]->(c_knight)
MERGE (ch_jean)-[:FROM_REGION]->(r_mond)
MERGE (ch_jean)-[:BELONGS_TO]->(f_kof)
MERGE (ch_jean)-[:WIELDS_ELEMENT]->(e_anemo)
MERGE (ch_jean)-[:USES_POWER_SOURCE]->(p_vision)
MERGE (ch_jean)-[:REPORTS_TO]->(ch_varka)

MERGE (ch_kaeya)-[:INSTANCE_OF]->(c_knight)
MERGE (ch_kaeya)-[:FROM_REGION]->(r_mond)
MERGE (ch_kaeya)-[:BELONGS_TO]->(f_kof)
MERGE (ch_kaeya)-[:WIELDS_ELEMENT]->(e_cryo)
MERGE (ch_kaeya)-[:USES_POWER_SOURCE]->(p_vision)
MERGE (ch_kaeya)-[:REPORTS_TO]->(ch_jean)

MERGE (ch_klee)-[:INSTANCE_OF]->(c_knight)
MERGE (ch_klee)-[:FROM_REGION]->(r_mond)
MERGE (ch_klee)-[:BELONGS_TO]->(f_kof)
MERGE (ch_klee)-[:WIELDS_ELEMENT]->(e_pyro)
MERGE (ch_klee)-[:USES_POWER_SOURCE]->(p_vision)
MERGE (ch_klee)-[:REPORTS_TO]->(ch_jean)

MERGE (ch_diluc)-[:INSTANCE_OF]->(c_mortal)
MERGE (ch_diluc)-[:FROM_REGION]->(r_mond)
MERGE (ch_diluc)-[:WIELDS_ELEMENT]->(e_pyro)
MERGE (ch_diluc)-[:USES_POWER_SOURCE]->(p_vision)

// --- Liyue (4) ---
MERGE (ch_zhongli)-[:INSTANCE_OF]->(c_archon)
MERGE (ch_zhongli)-[:FROM_REGION]->(r_liyue)
MERGE (ch_zhongli)-[:WIELDS_ELEMENT]->(e_geo)
MERGE (ch_zhongli)-[:USES_POWER_SOURCE]->(p_gnosis)

MERGE (ch_ningguang)-[:INSTANCE_OF]->(c_qixing)
MERGE (ch_ningguang)-[:FROM_REGION]->(r_liyue)
MERGE (ch_ningguang)-[:BELONGS_TO]->(f_qixing)
MERGE (ch_ningguang)-[:WIELDS_ELEMENT]->(e_geo)
MERGE (ch_ningguang)-[:USES_POWER_SOURCE]->(p_vision)

MERGE (ch_ganyu)-[:INSTANCE_OF]->(c_adeptus)
MERGE (ch_ganyu)-[:FROM_REGION]->(r_liyue)
MERGE (ch_ganyu)-[:BELONGS_TO]->(f_qixing)
MERGE (ch_ganyu)-[:WIELDS_ELEMENT]->(e_cryo)
MERGE (ch_ganyu)-[:USES_POWER_SOURCE]->(p_vision)
MERGE (ch_ganyu)-[:REPORTS_TO]->(ch_ningguang)
MERGE (ch_ganyu)-[:REPORTS_TO]->(ch_zhongli)

MERGE (ch_xiao)-[:INSTANCE_OF]->(c_adeptus)
MERGE (ch_xiao)-[:FROM_REGION]->(r_liyue)
MERGE (ch_xiao)-[:WIELDS_ELEMENT]->(e_anemo)
MERGE (ch_xiao)-[:USES_POWER_SOURCE]->(p_vision)
MERGE (ch_xiao)-[:REPORTS_TO]->(ch_zhongli)

// --- Inazuma (4) ---
MERGE (ch_raiden)-[:INSTANCE_OF]->(c_archon)
MERGE (ch_raiden)-[:FROM_REGION]->(r_inazuma)
MERGE (ch_raiden)-[:BELONGS_TO]->(f_shogunate)
MERGE (ch_raiden)-[:WIELDS_ELEMENT]->(e_electro)
MERGE (ch_raiden)-[:USES_POWER_SOURCE]->(p_gnosis)

MERGE (ch_yae)-[:INSTANCE_OF]->(c_divine)
MERGE (ch_yae)-[:FROM_REGION]->(r_inazuma)
MERGE (ch_yae)-[:BELONGS_TO]->(f_shogunate)
MERGE (ch_yae)-[:WIELDS_ELEMENT]->(e_electro)
MERGE (ch_yae)-[:USES_POWER_SOURCE]->(p_vision)

MERGE (ch_sara)-[:INSTANCE_OF]->(c_mortal)
MERGE (ch_sara)-[:FROM_REGION]->(r_inazuma)
MERGE (ch_sara)-[:BELONGS_TO]->(f_shogunate)
MERGE (ch_sara)-[:WIELDS_ELEMENT]->(e_electro)
MERGE (ch_sara)-[:USES_POWER_SOURCE]->(p_vision)
MERGE (ch_sara)-[:REPORTS_TO]->(ch_raiden)

MERGE (ch_kazuha)-[:INSTANCE_OF]->(c_mortal)
MERGE (ch_kazuha)-[:FROM_REGION]->(r_inazuma)
MERGE (ch_kazuha)-[:WIELDS_ELEMENT]->(e_anemo)
MERGE (ch_kazuha)-[:USES_POWER_SOURCE]->(p_vision)

// --- Sumeru (4) ---
MERGE (ch_nahida)-[:INSTANCE_OF]->(c_archon)
MERGE (ch_nahida)-[:FROM_REGION]->(r_sumeru)
MERGE (ch_nahida)-[:BELONGS_TO]->(f_akademiya)
MERGE (ch_nahida)-[:WIELDS_ELEMENT]->(e_dendro)
MERGE (ch_nahida)-[:USES_POWER_SOURCE]->(p_gnosis)

MERGE (ch_alhaitham)-[:INSTANCE_OF]->(c_scholar)
MERGE (ch_alhaitham)-[:FROM_REGION]->(r_sumeru)
MERGE (ch_alhaitham)-[:BELONGS_TO]->(f_akademiya)
MERGE (ch_alhaitham)-[:WIELDS_ELEMENT]->(e_dendro)
MERGE (ch_alhaitham)-[:USES_POWER_SOURCE]->(p_vision)
MERGE (ch_alhaitham)-[:REPORTS_TO]->(ch_nahida)

MERGE (ch_cyno)-[:INSTANCE_OF]->(c_scholar)
MERGE (ch_cyno)-[:FROM_REGION]->(r_sumeru)
MERGE (ch_cyno)-[:BELONGS_TO]->(f_akademiya)
MERGE (ch_cyno)-[:WIELDS_ELEMENT]->(e_electro)
MERGE (ch_cyno)-[:USES_POWER_SOURCE]->(p_vision)
MERGE (ch_cyno)-[:REPORTS_TO]->(ch_nahida)

MERGE (ch_wanderer)-[:INSTANCE_OF]->(c_divine)
MERGE (ch_wanderer)-[:FROM_REGION]->(r_sumeru)
MERGE (ch_wanderer)-[:BELONGS_TO]->(f_akademiya)
MERGE (ch_wanderer)-[:WIELDS_ELEMENT]->(e_anemo)
MERGE (ch_wanderer)-[:USES_POWER_SOURCE]->(p_vision)
MERGE (ch_wanderer)-[:REPORTS_TO]->(ch_nahida)

// --- Fontaine (3) ---
MERGE (ch_neuv)-[:INSTANCE_OF]->(c_sovereign)
MERGE (ch_neuv)-[:FROM_REGION]->(r_fontaine)
MERGE (ch_neuv)-[:BELONGS_TO]->(f_court)
MERGE (ch_neuv)-[:WIELDS_ELEMENT]->(e_hydro)
MERGE (ch_neuv)-[:USES_POWER_SOURCE]->(p_sovereign)

MERGE (ch_furina)-[:INSTANCE_OF]->(c_mortal)
MERGE (ch_furina)-[:FROM_REGION]->(r_fontaine)
MERGE (ch_furina)-[:BELONGS_TO]->(f_court)
MERGE (ch_furina)-[:WIELDS_ELEMENT]->(e_hydro)
MERGE (ch_furina)-[:USES_POWER_SOURCE]->(p_vision)

MERGE (ch_clorinde)-[:INSTANCE_OF]->(c_mortal)
MERGE (ch_clorinde)-[:FROM_REGION]->(r_fontaine)
MERGE (ch_clorinde)-[:BELONGS_TO]->(f_court)
MERGE (ch_clorinde)-[:WIELDS_ELEMENT]->(e_electro)
MERGE (ch_clorinde)-[:USES_POWER_SOURCE]->(p_vision)
MERGE (ch_clorinde)-[:REPORTS_TO]->(ch_neuv)

// --- Natlan (5) ---
MERGE (ch_mavuika)-[:INSTANCE_OF]->(c_archon)
MERGE (ch_mavuika)-[:FROM_REGION]->(r_natlan)
MERGE (ch_mavuika)-[:BELONGS_TO]->(f_natlan)
MERGE (ch_mavuika)-[:WIELDS_ELEMENT]->(e_pyro)
MERGE (ch_mavuika)-[:USES_POWER_SOURCE]->(p_gnosis)
MERGE (ch_mavuika)-[:USES_POWER_SOURCE]->(p_phlogiston)

MERGE (ch_xilonen)-[:INSTANCE_OF]->(c_natlan_hero)
MERGE (ch_xilonen)-[:FROM_REGION]->(r_natlan)
MERGE (ch_xilonen)-[:BELONGS_TO]->(f_natlan)
MERGE (ch_xilonen)-[:WIELDS_ELEMENT]->(e_geo)
MERGE (ch_xilonen)-[:USES_POWER_SOURCE]->(p_vision)
MERGE (ch_xilonen)-[:USES_POWER_SOURCE]->(p_phlogiston)
MERGE (ch_xilonen)-[:REPORTS_TO]->(ch_mavuika)

MERGE (ch_mualani)-[:INSTANCE_OF]->(c_natlan_hero)
MERGE (ch_mualani)-[:FROM_REGION]->(r_natlan)
MERGE (ch_mualani)-[:BELONGS_TO]->(f_natlan)
MERGE (ch_mualani)-[:WIELDS_ELEMENT]->(e_hydro)
MERGE (ch_mualani)-[:USES_POWER_SOURCE]->(p_vision)
MERGE (ch_mualani)-[:USES_POWER_SOURCE]->(p_phlogiston)
MERGE (ch_mualani)-[:REPORTS_TO]->(ch_mavuika)

MERGE (ch_kinich)-[:INSTANCE_OF]->(c_natlan_hero)
MERGE (ch_kinich)-[:FROM_REGION]->(r_natlan)
MERGE (ch_kinich)-[:BELONGS_TO]->(f_natlan)
MERGE (ch_kinich)-[:WIELDS_ELEMENT]->(e_dendro)
MERGE (ch_kinich)-[:USES_POWER_SOURCE]->(p_vision)
MERGE (ch_kinich)-[:USES_POWER_SOURCE]->(p_phlogiston)
MERGE (ch_kinich)-[:REPORTS_TO]->(ch_mavuika)

MERGE (ch_yohual)-[:INSTANCE_OF]->(c_angel)
MERGE (ch_yohual)-[:FROM_REGION]->(r_natlan)
MERGE (ch_yohual)-[:BELONGS_TO]->(f_natlan)
MERGE (ch_yohual)-[:USES_POWER_SOURCE]->(p_phlogiston)

// --- Nod-Krai (3) ---
MERGE (ch_columbina)-[:INSTANCE_OF]->(c_moon)
MERGE (ch_columbina)-[:FROM_REGION]->(r_nodkrai)
MERGE (ch_columbina)-[:BELONGS_TO]->(f_frostmoon)
MERGE (ch_columbina)-[:WIELDS_ELEMENT]->(e_hydro)
MERGE (ch_columbina)-[:USES_POWER_SOURCE]->(p_kuuvahki)

MERGE (ch_lauma)-[:INSTANCE_OF]->(c_mortal)
MERGE (ch_lauma)-[:FROM_REGION]->(r_nodkrai)
MERGE (ch_lauma)-[:BELONGS_TO]->(f_frostmoon)
MERGE (ch_lauma)-[:WIELDS_ELEMENT]->(e_dendro)
MERGE (ch_lauma)-[:USES_POWER_SOURCE]->(p_kuuvahki)
MERGE (ch_lauma)-[:REPORTS_TO]->(ch_columbina)

MERGE (ch_flins)-[:INSTANCE_OF]->(c_mortal)
MERGE (ch_flins)-[:FROM_REGION]->(r_nodkrai)
MERGE (ch_flins)-[:BELONGS_TO]->(f_light)
MERGE (ch_flins)-[:WIELDS_ELEMENT]->(e_electro)
MERGE (ch_flins)-[:USES_POWER_SOURCE]->(p_vision)
MERGE (ch_flins)-[:USES_POWER_SOURCE]->(p_kuuvahki)

// --- Snezhnaya / Fatui (8) ---
MERGE (ch_tsaritsa)-[:INSTANCE_OF]->(c_archon)
MERGE (ch_tsaritsa)-[:FROM_REGION]->(r_snezhnaya)
MERGE (ch_tsaritsa)-[:BELONGS_TO]->(f_fatui)
MERGE (ch_tsaritsa)-[:WIELDS_ELEMENT]->(e_cryo)
MERGE (ch_tsaritsa)-[:USES_POWER_SOURCE]->(p_gnosis)

MERGE (ch_pierro)-[:INSTANCE_OF]->(c_harbinger)
MERGE (ch_pierro)-[:FROM_REGION]->(r_snezhnaya)
MERGE (ch_pierro)-[:BELONGS_TO]->(f_fatui)
MERGE (ch_pierro)-[:USES_POWER_SOURCE]->(p_delusion)
MERGE (ch_pierro)-[:REPORTS_TO]->(ch_tsaritsa)

MERGE (ch_capitano)-[:INSTANCE_OF]->(c_harbinger)
MERGE (ch_capitano)-[:FROM_REGION]->(r_snezhnaya)
MERGE (ch_capitano)-[:BELONGS_TO]->(f_fatui)
MERGE (ch_capitano)-[:WIELDS_ELEMENT]->(e_cryo)
MERGE (ch_capitano)-[:USES_POWER_SOURCE]->(p_delusion)
MERGE (ch_capitano)-[:REPORTS_TO]->(ch_pierro)

MERGE (ch_tartaglia)-[:INSTANCE_OF]->(c_harbinger)
MERGE (ch_tartaglia)-[:FROM_REGION]->(r_snezhnaya)
MERGE (ch_tartaglia)-[:BELONGS_TO]->(f_fatui)
MERGE (ch_tartaglia)-[:WIELDS_ELEMENT]->(e_hydro)
MERGE (ch_tartaglia)-[:WIELDS_ELEMENT]->(e_electro)
MERGE (ch_tartaglia)-[:USES_POWER_SOURCE]->(p_vision)
MERGE (ch_tartaglia)-[:USES_POWER_SOURCE]->(p_delusion)
MERGE (ch_tartaglia)-[:REPORTS_TO]->(ch_pierro)

MERGE (ch_arlecchino)-[:INSTANCE_OF]->(c_harbinger)
MERGE (ch_arlecchino)-[:FROM_REGION]->(r_snezhnaya)
MERGE (ch_arlecchino)-[:BELONGS_TO]->(f_fatui)
MERGE (ch_arlecchino)-[:WIELDS_ELEMENT]->(e_pyro)
MERGE (ch_arlecchino)-[:USES_POWER_SOURCE]->(p_vision)
MERGE (ch_arlecchino)-[:USES_POWER_SOURCE]->(p_delusion)
MERGE (ch_arlecchino)-[:REPORTS_TO]->(ch_pierro)

MERGE (ch_sandrone)-[:INSTANCE_OF]->(c_harbinger)
MERGE (ch_sandrone)-[:FROM_REGION]->(r_snezhnaya)
MERGE (ch_sandrone)-[:BELONGS_TO]->(f_fatui)
MERGE (ch_sandrone)-[:REPORTS_TO]->(ch_pierro)

MERGE (ch_dottore)-[:INSTANCE_OF]->(c_harbinger)
MERGE (ch_dottore)-[:FROM_REGION]->(r_snezhnaya)
MERGE (ch_dottore)-[:BELONGS_TO]->(f_fatui)
MERGE (ch_dottore)-[:REPORTS_TO]->(ch_pierro)

MERGE (ch_signora)-[:INSTANCE_OF]->(c_harbinger)
MERGE (ch_signora)-[:FROM_REGION]->(r_snezhnaya)
MERGE (ch_signora)-[:BELONGS_TO]->(f_fatui)
MERGE (ch_signora)-[:WIELDS_ELEMENT]->(e_cryo)
MERGE (ch_signora)-[:WIELDS_ELEMENT]->(e_pyro)
MERGE (ch_signora)-[:USES_POWER_SOURCE]->(p_delusion)
MERGE (ch_signora)-[:REPORTS_TO]->(ch_pierro)

// --- Celestia (6) ---
MERGE (ch_phanes)-[:INSTANCE_OF]->(c_outlander)
MERGE (ch_phanes)-[:FROM_REGION]->(r_celestia)
MERGE (ch_phanes)-[:BELONGS_TO]->(f_celestia)
MERGE (ch_phanes)-[:USES_POWER_SOURCE]->(p_shade)

MERGE (ch_istaroth)-[:INSTANCE_OF]->(c_shade)
MERGE (ch_istaroth)-[:FROM_REGION]->(r_celestia)
MERGE (ch_istaroth)-[:BELONGS_TO]->(f_celestia)
MERGE (ch_istaroth)-[:WIELDS_ELEMENT]->(e_anemo)
MERGE (ch_istaroth)-[:USES_POWER_SOURCE]->(p_shade)
MERGE (ch_istaroth)-[:REPORTS_TO]->(ch_phanes)

MERGE (ch_ronova)-[:INSTANCE_OF]->(c_shade)
MERGE (ch_ronova)-[:FROM_REGION]->(r_celestia)
MERGE (ch_ronova)-[:BELONGS_TO]->(f_celestia)
MERGE (ch_ronova)-[:WIELDS_ELEMENT]->(e_pyro)
MERGE (ch_ronova)-[:USES_POWER_SOURCE]->(p_shade)
MERGE (ch_ronova)-[:REPORTS_TO]->(ch_phanes)
MERGE (ch_yohual)-[:REPORTS_TO]->(ch_ronova)

MERGE (ch_rhine)-[:INSTANCE_OF]->(c_shade)
MERGE (ch_rhine)-[:FROM_REGION]->(r_celestia)
MERGE (ch_rhine)-[:BELONGS_TO]->(f_celestia)
MERGE (ch_rhine)-[:BELONGS_TO]->(f_hex)
MERGE (ch_rhine)-[:BELONGS_TO]->(f_sinners)
MERGE (ch_rhine)-[:WIELDS_ELEMENT]->(e_geo)
MERGE (ch_rhine)-[:USES_POWER_SOURCE]->(p_shade)
MERGE (ch_rhine)-[:REPORTS_TO]->(ch_phanes)

MERGE (ch_asmoday)-[:INSTANCE_OF]->(c_shade)
MERGE (ch_asmoday)-[:FROM_REGION]->(r_celestia)
MERGE (ch_asmoday)-[:BELONGS_TO]->(f_celestia)
MERGE (ch_asmoday)-[:USES_POWER_SOURCE]->(p_shade)
MERGE (ch_asmoday)-[:REPORTS_TO]->(ch_phanes)

MERGE (ch_nicole)-[:INSTANCE_OF]->(c_angel)
MERGE (ch_nicole)-[:FROM_REGION]->(r_celestia)
MERGE (ch_nicole)-[:BELONGS_TO]->(f_hex)
MERGE (ch_nicole)-[:WIELDS_ELEMENT]->(e_pyro)
MERGE (ch_nicole)-[:USES_POWER_SOURCE]->(p_shade)

// --- Khaenri'ah (1) ---
MERGE (ch_rerir)-[:INSTANCE_OF]->(c_mortal)
MERGE (ch_rerir)-[:FROM_REGION]->(r_khaenriah)
MERGE (ch_rerir)-[:BELONGS_TO]->(f_sinners)
MERGE (ch_rerir)-[:WIELDS_ELEMENT]->(e_electro)
MERGE (ch_rerir)-[:USES_POWER_SOURCE]->(p_abyss)

// --- Outlander (1) ---
MERGE (ch_traveler)-[:INSTANCE_OF]->(c_outlander)
MERGE (ch_traveler)-[:WIELDS_ELEMENT]->(e_anemo)
MERGE (ch_traveler)-[:WIELDS_ELEMENT]->(e_geo)
MERGE (ch_traveler)-[:WIELDS_ELEMENT]->(e_electro)
MERGE (ch_traveler)-[:WIELDS_ELEMENT]->(e_dendro)
MERGE (ch_traveler)-[:WIELDS_ELEMENT]->(e_hydro)
MERGE (ch_traveler)-[:WIELDS_ELEMENT]->(e_pyro)
MERGE (ch_traveler)-[:USES_POWER_SOURCE]->(p_outlander)

// ------------------------------------------------------------------------------
// 8. RELASI ALIANSI & KONFLIK LINTAS REGION
// ------------------------------------------------------------------------------
MERGE (ch_venti)-[:ALLIED_WITH]->(ch_zhongli)
MERGE (ch_venti)-[:ALLIED_WITH]->(ch_jean)
MERGE (ch_venti)-[:ALLIED_WITH]->(ch_traveler)
MERGE (ch_venti)-[:ALLIED_WITH]->(ch_mavuika)
MERGE (ch_venti)-[:ALLIED_WITH]->(ch_istaroth)
MERGE (ch_venti)-[:ALLIED_WITH]->(ch_nicole)
MERGE (ch_varka)-[:ALLIED_WITH]->(ch_flins)
MERGE (ch_diluc)-[:ALLIED_WITH]->(ch_jean)
MERGE (ch_diluc)-[:ALLIED_WITH]->(ch_kaeya)
MERGE (ch_jean)-[:ALLIED_WITH]->(ch_ningguang)
MERGE (ch_jean)-[:ALLIED_WITH]->(ch_traveler)
MERGE (ch_zhongli)-[:ALLIED_WITH]->(ch_ningguang)
MERGE (ch_zhongli)-[:ALLIED_WITH]->(ch_raiden)
MERGE (ch_zhongli)-[:ALLIED_WITH]->(ch_tartaglia)
MERGE (ch_zhongli)-[:ALLIED_WITH]->(ch_traveler)
MERGE (ch_xiao)-[:ALLIED_WITH]->(ch_traveler)
MERGE (ch_ganyu)-[:ALLIED_WITH]->(ch_yae)
MERGE (ch_ningguang)-[:ALLIED_WITH]->(ch_kazuha)
MERGE (ch_raiden)-[:ALLIED_WITH]->(ch_yae)
MERGE (ch_raiden)-[:ALLIED_WITH]->(ch_istaroth)
MERGE (ch_raiden)-[:ALLIED_WITH]->(ch_neuv)
MERGE (ch_raiden)-[:ALLIED_WITH]->(ch_xilonen)
MERGE (ch_yae)-[:ALLIED_WITH]->(ch_traveler)
MERGE (ch_kazuha)-[:ALLIED_WITH]->(ch_traveler)
MERGE (ch_nahida)-[:ALLIED_WITH]->(ch_traveler)
MERGE (ch_nahida)-[:ALLIED_WITH]->(ch_wanderer)
MERGE (ch_nahida)-[:ALLIED_WITH]->(ch_mavuika)
MERGE (ch_alhaitham)-[:ALLIED_WITH]->(ch_cyno)
MERGE (ch_neuv)-[:ALLIED_WITH]->(ch_furina)
MERGE (ch_neuv)-[:ALLIED_WITH]->(ch_traveler)
MERGE (ch_neuv)-[:ALLIED_WITH]->(ch_arlecchino)
MERGE (ch_neuv)-[:ALLIED_WITH]->(ch_xilonen)
MERGE (ch_mavuika)-[:ALLIED_WITH]->(ch_traveler)
MERGE (ch_mavuika)-[:ALLIED_WITH]->(ch_capitano)
MERGE (ch_mavuika)-[:ALLIED_WITH]->(ch_yohual)
MERGE (ch_xilonen)-[:ALLIED_WITH]->(ch_mualani)
MERGE (ch_mualani)-[:ALLIED_WITH]->(ch_kinich)
MERGE (ch_mualani)-[:ALLIED_WITH]->(ch_traveler)
MERGE (ch_yohual)-[:ALLIED_WITH]->(ch_capitano)
MERGE (ch_columbina)-[:ALLIED_WITH]->(ch_lauma)
MERGE (ch_columbina)-[:ALLIED_WITH]->(ch_traveler)
MERGE (ch_lauma)-[:ALLIED_WITH]->(ch_flins)
MERGE (ch_capitano)-[:ALLIED_WITH]->(ch_tartaglia)
MERGE (ch_tartaglia)-[:ALLIED_WITH]->(ch_traveler)
MERGE (ch_istaroth)-[:ALLIED_WITH]->(ch_nicole)
MERGE (ch_rhine)-[:ALLIED_WITH]->(ch_nicole)

MERGE (ch_jean)-[:OPPOSES]->(f_fatui)
MERGE (ch_diluc)-[:OPPOSES]->(f_fatui)
MERGE (ch_diluc)-[:OPPOSES]->(ch_dottore)
MERGE (ch_varka)-[:OPPOSES]->(ch_rerir)
MERGE (ch_raiden)-[:OPPOSES]->(f_fatui)
MERGE (ch_raiden)-[:OPPOSES]->(ch_signora)
MERGE (ch_kazuha)-[:OPPOSES]->(ch_raiden)
MERGE (ch_nahida)-[:OPPOSES]->(ch_dottore)
MERGE (ch_wanderer)-[:OPPOSES]->(ch_dottore)
MERGE (ch_neuv)-[:OPPOSES]->(f_fatui)
MERGE (ch_neuv)-[:OPPOSES]->(f_celestia)
MERGE (ch_columbina)-[:OPPOSES]->(ch_dottore)
MERGE (ch_lauma)-[:OPPOSES]->(f_fatui)
MERGE (ch_flins)-[:OPPOSES]->(ch_rerir)
MERGE (ch_sandrone)-[:OPPOSES]->(ch_dottore)
MERGE (ch_tsaritsa)-[:OPPOSES]->(f_celestia)
MERGE (ch_tsaritsa)-[:OPPOSES]->(ch_ronova)
MERGE (ch_pierro)-[:OPPOSES]->(f_celestia)
MERGE (ch_pierro)-[:OPPOSES]->(ch_ronova)
MERGE (ch_ronova)-[:OPPOSES]->(f_fatui)
MERGE (ch_phanes)-[:OPPOSES]->(f_sinners)
MERGE (ch_rerir)-[:OPPOSES]->(f_celestia)
MERGE (ch_signora)-[:OPPOSES]->(ch_venti)
MERGE (ch_traveler)-[:OPPOSES]->(ch_dottore)
MERGE (ch_traveler)-[:OPPOSES]->(ch_rerir);
