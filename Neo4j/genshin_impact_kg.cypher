// ==============================================================================
// Final Project RSBP 2026 - Pasangan Model C (Neo4j Cypher)
// Bagian 1: Constraint & Pembuatan Seluruh Node (:Class dan :Individual)
// Tanpa Relationship (Relationship ditambahkan pada tahap berikutnya)
// ==============================================================================
// Total: 23 :Class + 83 :Individual = 106 node (189 label, 113 atribut SET),
// 100% konsisten dengan teyvat_kg.cypher dan teyvat_kb.pl, idempoten MERGE.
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
MERGE (ch_traveler:Individual:Character {name: 'traveler'}) SET ch_traveler.display_name = 'Traveler';
