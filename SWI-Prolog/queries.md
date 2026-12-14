# Query SWI-Prolog — Teyvat Knowledge System

Kumpulan query SWI-Prolog untuk menjawab **Competency Questions (CQ1–CQ9)** berdasarkan basis pengetahuan pada [entities.pl](entities.pl).

## Cara Menjalankan
1. Jalankan SWI-Prolog pada direktori `SWI-Prolog`:
   ```prolog
   ?- [entities].
   ```
2. Untuk CQ yang memerlukan aturan inferensi (**CQ2–CQ9**), muat terlebih dahulu aturan bantu di bagian **Aturan Inferensi** di bawah (misalnya disimpan ke file terpisah seperti `rules.pl` dan dimuat dengan `?- [entities, rules].`).

---

## Aturan Inferensi Pendukung (untuk CQ2–CQ9)

```prolog
% --- CQ2: Pewarisan kelas (Inheritance) ---
subclass_of(C, C) :-
    node_label(C, class).
subclass_of(Sub, Super) :-
    is_a(Sub, Mid),
    subclass_of(Mid, Super).

is_instance_of_class(Indiv, Class) :-
    instance_of(Indiv, DirectClass),
    subclass_of(DirectClass, Class).

% --- CQ3: Hierarki pelaporan transitif (Transitivity) ---
superior_of(Sub, Sup) :-
    reports_to(Sub, Sup).
superior_of(Sub, Sup) :-
    reports_to(Sub, Mid),
    superior_of(Mid, Sup).

% --- CQ4 & CQ5: Pengecualian aturan default Vision ---
exempt_from_vision_char(C) :-
    instance_of(C, DirectClass),
    subclass_of(DirectClass, Class),
    node_property(Class, exempt_from_vision, true).

% --- CQ6: Rute terpendek jaringan antarnegara (BFS) ---
region_edge(A, B) :- connected_to(A, B).
region_edge(A, B) :- connected_to(B, A).

nation_edge(A, B) :-
    region_edge(A, B),
    instance_of(A, seven_nation),
    instance_of(B, seven_nation).

shortest_nation_path(Start, Goal, Path) :-
    bfs([[Start]], Goal, RevPath),
    reverse(RevPath, Path).

bfs([[Goal|Rest]|_], Goal, [Goal|Rest]) :- !.
bfs([CurrentPath|OtherPaths], Goal, Result) :-
    CurrentPath = [Current|_],
    findall([Next|CurrentPath],
            (nation_edge(Current, Next), \+ member(Next, CurrentPath)),
            NextPaths),
    append(OtherPaths, NextPaths, UpdatedQueue),
    bfs(UpdatedQueue, Goal, Result).

% --- CQ7: Rantai aliansi maksimal N langkah (DFS berbatas) ---
allied(A, B) :- allied_with(A, B).
allied(A, B) :- allied_with(B, A).

alliance_chain(Start, Goal, MaxSteps, Path) :-
    alliance_dfs(Start, Goal, MaxSteps, [Start], RevPath),
    reverse(RevPath, Path).

alliance_dfs(Goal, Goal, _, Visited, Visited).
alliance_dfs(Current, Goal, StepsLeft, Visited, Path) :-
    StepsLeft > 0,
    allied(Current, Next),
    \+ member(Next, Visited),
    NextSteps is StepsLeft - 1,
    alliance_dfs(Next, Goal, NextSteps, [Next|Visited], Path).

% --- CQ8: Reaksi elemental & pengecekan permusuhan/konflik faksi ---
can_react(E1, E2, Reaction) :- reacts_with(E1, E2, Reaction).
can_react(E1, E2, Reaction) :- reacts_with(E2, E1, Reaction).

direct_conflict(C1, C2) :- opposes(C1, C2).
direct_conflict(C1, C2) :- opposes(C2, C1).

faction_conflict(C1, C2) :-
    belongs_to(C2, F2),
    opposes(C1, F2).
faction_conflict(C1, C2) :-
    belongs_to(C1, F1),
    opposes(C2, F1).
```

---

## Daftar Query (CQ1–CQ9)

### CQ1 — Karakter dari Liyue dan Elemennya *(Fakta)*
> Karakter mana saja yang berasal dari `liyue` beserta elemen yang mereka kuasai?

```prolog
?- from_region(Character, liyue),
   wields_element(Character, Element).
```

---

### CQ2 — Seluruh Individu Kategori `divine_being` *(Inferensi: Inheritance)*
> Siapa saja seluruh individu yang termasuk kategori `divine_being` (termasuk subkelasnya)?

```prolog
?- is_instance_of_class(Character, divine_being),
   instance_of(Character, DirectClass).
```

---

### CQ3 — Atasan Langsung & Tidak Langsung `klee` dan `tartaglia` *(Inferensi: Transitivity)*
> Siapa saja atasan langsung maupun tidak langsung dari `klee` dan `tartaglia`?

```prolog
?- member(Subordinate, [klee, tartaglia]),
   superior_of(Subordinate, Superior).
```

---

### CQ4 — Pengguna Elemen Tanpa `vision` *(Inferensi & Pengecualian)*
> Karakter pengguna elemen mana saja yang tetap dapat memakai elemen tanpa `vision` (pengecualian aturan default)?

```prolog
?- node_label(Character, character),
   wields_element(Character, _),
   \+ uses_power_source(Character, vision),
   setof(E, wields_element(Character, E), Elements),
   findall(P, uses_power_source(Character, P), PowerSources),
   (   exempt_from_vision_char(Character)
   ->  Reason = exempt_class_rule
   ;   Reason = alternative_power_source
   ).
```

*(Catatan: `character` memiliki `default_needs_vision = true`, sedangkan kelas seperti `archon`, `shade`, `moon_goddess`, `dragon_sovereign`, `angel`, dan `outlander` memiliki `exempt_from_vision = true`. Karakter non-pengecualian kelas yang memakai elemen tanpa `vision` menggunakan sumber kekuatan alternatif seperti `delusion`, `kuuvahki`, atau `abyssal_power`.)*

---

### CQ5 — Informasi Tidak Lengkap (`power_source`) & Vision Hunt Decree *(Informasi Tidak Lengkap & Pengecualian)*
> Karakter mana saja yang belum memiliki catatan `power_source`, dan karakter mana yang terdampak Vision Hunt Decree?

**Bagian A — Karakter tanpa catatan `power_source` (Closed-World Assumption):**
```prolog
?- node_label(Character, character),
   \+ uses_power_source(Character, _).
```

**Bagian B — Karakter yang terdampak Vision Hunt Decree (berasal dari `inazuma`, pengguna `vision`, bukan kelas pengecualian):**
```prolog
?- from_region(Character, inazuma),
   uses_power_source(Character, vision),
   \+ exempt_from_vision_char(Character),
   (   belongs_to(Character, inazuma_shogunate)
   ->  Status = shogunate_affiliated
   ;   Status = non_shogunate
   ).
```

*(Catatan: `raiden_shogun` tidak terdampak karena bukan pemegang `vision` dan termasuk kelas `archon` yang dikecualikan.)*

---

### CQ6 — Rute Geografis Terpendek `mondstadt` ke `inazuma` *(Inferensi: Pathfinding)*
> Apa rute perjalanan geografis terpendek dari `mondstadt` ke `inazuma` melalui jaringan antarnegara?

```prolog
?- shortest_nation_path(mondstadt, inazuma, Route),
   length(Route, NodesCount),
   Hops is NodesCount - 1.
```

---

### CQ7 — Rantai Aliansi `diluc` ke `neuvillette` (Maksimal 3 Langkah) *(Inferensi: Pathfinding)*
> Bagaimana rantai aliansi (maksimal 3 langkah) yang menghubungkan `diluc` dengan `neuvillette`?

```prolog
?- alliance_chain(diluc, neuvillette, 3, Chain),
   length(Chain, NodesCount),
   Steps is NodesCount - 1.
```

---

### CQ8 — Pasangan Lintas Negara Pembentuk `vaporize` atau `melt` Tanpa Konflik *(Inferensi Multi-Kondisi)*
> Pasangan karakter lintas negara mana yang dapat membentuk reaksi `vaporize` atau `melt` tanpa permusuhan langsung maupun konflik faksi?

```prolog
?- from_region(C1, R1),
   from_region(C2, R2),
   C1 @< C2,
   R1 \= R2,
   wields_element(C1, E1),
   wields_element(C2, E2),
   can_react(E1, E2, Reaction),
   member(Reaction, [vaporize, melt]),
   \+ direct_conflict(C1, C2),
   \+ faction_conflict(C1, C2).
```

*(Catatan: Jika ingin membatasi hanya pada negara dalam Seven Nations, tambahkan `instance_of(R1, seven_nation), instance_of(R2, seven_nation)`.)*

---

### CQ9 — Anggota `fatui` yang Beraliansi dengan Pihak yang Memusuhi `fatui` atau Rekannya *(Inferensi & Pengecualian)*
> Anggota `fatui` mana saja yang beraliansi dengan karakter yang memusuhi `fatui` atau rekan `fatui` lainnya?

```prolog
?- belongs_to(FatuiMember, fatui),
   allied(FatuiMember, Ally),
   (   opposes(Ally, fatui),
       Target = fatui
   ;   opposes(Ally, Target),
       belongs_to(Target, fatui),
       Target \= FatuiMember
   ).
```
