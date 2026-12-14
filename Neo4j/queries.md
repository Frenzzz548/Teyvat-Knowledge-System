# Query Neo4j Cypher — Teyvat Knowledge System

Kumpulan query Cypher untuk menjawab **Competency Questions (CQ1–CQ9)** pada knowledge graph yang dibuat oleh [genshin_impact_kg.cypher](genshin_impact_kg.cypher).

---

## CQ1 — Karakter dari Liyue dan Elemennya *(Fakta)*
> Karakter mana saja yang berasal dari `liyue` beserta elemen yang mereka kuasai?

```cypher
MATCH (c:Character)-[:FROM_REGION]->(:Region {name: 'liyue'}),
      (c)-[:WIELDS_ELEMENT]->(e:Element)
RETURN c.name AS character,
       c.display_name AS display_name,
       e.name AS element
ORDER BY character, element;
```

---

## CQ2 — Seluruh Individu Kategori `divine_being` *(Inferensi: Inheritance)*
> Siapa saja seluruh individu yang termasuk kategori `divine_being` (termasuk subkelasnya)?

```cypher
MATCH (i:Individual)-[:INSTANCE_OF]->(c:Class)-[:IS_A*0..]->(:Class {name: 'divine_being'})
RETURN i.name AS character,
       i.display_name AS display_name,
       c.name AS direct_class
ORDER BY direct_class, character;
```

---

## CQ3 — Atasan Langsung & Tidak Langsung `klee` dan `tartaglia` *(Inferensi: Transitivity)*
> Siapa saja atasan langsung maupun tidak langsung dari `klee` dan `tartaglia`?

```cypher
MATCH path = (c:Character)-[:REPORTS_TO*1..]->(sup:Character)
WHERE c.name IN ['klee', 'tartaglia']
RETURN c.name AS subordinate,
       sup.name AS superior,
       sup.display_name AS superior_name,
       length(path) AS level
ORDER BY subordinate, level;
```

---

## CQ4 — Pengguna Elemen Tanpa `vision` *(Inferensi & Pengecualian)*
> Karakter pengguna elemen mana saja yang tetap dapat memakai elemen tanpa `vision` (pengecualian aturan default)?

```cypher
MATCH (c:Character)-[:WIELDS_ELEMENT]->(e:Element)
WHERE NOT (c)-[:USES_POWER_SOURCE]->(:PowerSource {name: 'vision'})
OPTIONAL MATCH (c)-[:INSTANCE_OF]->(:Class)-[:IS_A*0..]->(exClass:Class {exempt_from_vision: true})
OPTIONAL MATCH (c)-[:USES_POWER_SOURCE]->(p:PowerSource)
RETURN c.name AS character,
       c.display_name AS display_name,
       collect(DISTINCT e.name) AS elements,
       collect(DISTINCT p.name) AS power_sources,
       (count(exClass) > 0) AS exempt_class_rule
ORDER BY character;
```

*(Catatan: Kelas `character` memiliki `default_needs_vision = true`, sedangkan kelas `archon`, `shade`, `moon_goddess`, `dragon_sovereign`, `angel`, dan `outlander` memiliki `exempt_from_vision = true`. Karakter lain di luar pengecualian kelas tersebut memakai elemen lewat sumber kekuatan non-Vision seperti `delusion`, `kuuvahki`, atau `abyssal_power`.)*

---

## CQ5 — Informasi Tidak Lengkap (`power_source`) & Vision Hunt Decree *(Informasi Tidak Lengkap & Pengecualian)*
> Karakter mana saja yang belum memiliki catatan `power_source`, dan karakter mana yang terdampak Vision Hunt Decree?

### Bagian A — Karakter tanpa catatan `power_source`
```cypher
MATCH (c:Character)
WHERE NOT (c)-[:USES_POWER_SOURCE]->(:PowerSource)
RETURN c.name AS character,
       c.display_name AS display_name
ORDER BY character;
```

### Bagian B — Karakter terdampak Vision Hunt Decree
*(Karakter dari `inazuma` yang menggunakan `vision` dan tidak termasuk kelas `exempt_from_vision = true`)*
```cypher
MATCH (c:Character)-[:FROM_REGION]->(:Region {name: 'inazuma'}),
      (c)-[:USES_POWER_SOURCE]->(:PowerSource {name: 'vision'})
WHERE NOT EXISTS {
    MATCH (c)-[:INSTANCE_OF]->(:Class)-[:IS_A*0..]->(:Class {exempt_from_vision: true})
}
OPTIONAL MATCH (c)-[:BELONGS_TO]->(f:Faction {name: 'inazuma_shogunate'})
RETURN c.name AS character,
       c.display_name AS display_name,
       CASE WHEN f IS NOT NULL THEN 'shogunate_affiliated' ELSE 'non_shogunate' END AS status
ORDER BY character;
```

---

## CQ6 — Rute Geografis Terpendek `mondstadt` ke `inazuma` *(Inferensi: Pathfinding)*
> Apa rute perjalanan geografis terpendek dari `mondstadt` ke `inazuma` melalui jaringan antarnegara?

```cypher
MATCH (start:Region {name: 'mondstadt'}),
      (goal:Region {name: 'inazuma'}),
      p = shortestPath((start)-[:CONNECTED_TO*]-(goal))
WHERE ALL(n IN nodes(p) WHERE (n)-[:INSTANCE_OF]->(:Class {name: 'seven_nation'}))
RETURN [n IN nodes(p) | n.name] AS route,
       length(p) AS hops;
```

---

## CQ7 — Rantai Aliansi `diluc` ke `neuvillette` (Maksimal 3 Langkah) *(Inferensi: Pathfinding)*
> Bagaimana rantai aliansi (maksimal 3 langkah) yang menghubungkan `diluc` dengan `neuvillette`?

```cypher
MATCH p = (a:Character {name: 'diluc'})-[:ALLIED_WITH*1..3]-(b:Character {name: 'neuvillette'})
WHERE ALL(n IN nodes(p) WHERE single(x IN nodes(p) WHERE x = n))
RETURN [n IN nodes(p) | n.name] AS alliance_chain,
       length(p) AS steps
ORDER BY steps;
```

---

## CQ8 — Pasangan Lintas Negara Pembentuk `vaporize` atau `melt` Tanpa Konflik *(Inferensi Multi-Kondisi)*
> Pasangan karakter lintas negara mana yang dapat membentuk reaksi `vaporize` atau `melt` tanpa permusuhan langsung maupun konflik faksi?

```cypher
MATCH (c1:Character)-[:FROM_REGION]->(r1:Region),
      (c2:Character)-[:FROM_REGION]->(r2:Region),
      (c1)-[:WIELDS_ELEMENT]->(e1:Element)-[rel:REACTS_WITH]-(e2:Element)<-[:WIELDS_ELEMENT]-(c2)
WHERE c1.name < c2.name
  AND r1 <> r2
  AND rel.reaction IN ['vaporize', 'melt']
  AND NOT (c1)-[:OPPOSES]-(c2)
  AND NOT EXISTS {
      MATCH (c1)-[:OPPOSES]->(:Faction)<-[:BELONGS_TO]-(c2)
  }
  AND NOT EXISTS {
      MATCH (c2)-[:OPPOSES]->(:Faction)<-[:BELONGS_TO]-(c1)
  }
RETURN c1.name AS character_1,
       r1.name AS region_1,
       e1.name AS element_1,
       c2.name AS character_2,
       r2.name AS region_2,
       e2.name AS element_2,
       rel.reaction AS reaction
ORDER BY reaction, character_1, character_2;
```

*(Catatan: Jika ingin membatasi hanya pada negara dalam `seven_nation`, tambahkan `AND (r1)-[:INSTANCE_OF]->(:Class {name: 'seven_nation'}) AND (r2)-[:INSTANCE_OF]->(:Class {name: 'seven_nation'})`.)*

---

## CQ9 — Anggota `fatui` yang Beraliansi dengan Pihak yang Memusuhi `fatui` atau Rekannya *(Inferensi & Pengecualian)*
> Anggota `fatui` mana saja yang beraliansi dengan karakter yang memusuhi `fatui` atau rekan `fatui` lainnya?

```cypher
MATCH (m:Character)-[:BELONGS_TO]->(fatui:Faction {name: 'fatui'}),
      (m)-[:ALLIED_WITH]-(ally:Character)
WHERE (ally)-[:OPPOSES]->(fatui)
   OR EXISTS {
       MATCH (ally)-[:OPPOSES]->(other:Character)-[:BELONGS_TO]->(fatui)
       WHERE other <> m
   }
OPTIONAL MATCH (ally)-[:OPPOSES]->(target)
WHERE target = fatui OR ((target)-[:BELONGS_TO]->(fatui) AND target <> m)
RETURN m.name AS fatui_member,
       ally.name AS allied_character,
       collect(DISTINCT target.name) AS opposed_targets
ORDER BY fatui_member, allied_character;
```
