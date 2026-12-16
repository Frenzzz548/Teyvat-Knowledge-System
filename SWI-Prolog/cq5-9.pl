% CQ5 (Inferensi - Informasi Tidak Lengkap & CWA):
% (a) Karakter tanpa catatan power_source; (b) Karakter terdampak Vision Hunt Decree
cq5_missing_power(Missing) :-
    setof(C, no_recorded_power_source(C), Missing).

cq5_vulnerable(Vulnerable) :-
    setof(C, vulnerable_to_vision_hunt(C), Vulnerable).

% CQ6 (Inferensi - Pathfinding): Rute terpendek dari inazuma ke celestia
cq6(Paths) :-
    setof(Hops-Path, shortest_region_path(inazuma, celestia, Path, Hops), Paths).

% CQ7 (Inferensi - Jalur Sosial): Rantai aliansi maks 3 langkah dari diluc ke mavuika
cq7(Paths) :-
    setof(Path, alliance_path(diluc, mavuika, 3, Path), Paths).

% CQ8 (Inferensi Multi-Kondisi): Pasangan lintas region sinergi vaporize/melt tanpa permusuhan
cq8(Pairs) :-
    setof(C1-C2-R, (
        member(R, [vaporize, melt]),
        cross_region_synergy(C1, C2, R)
    ), Pairs).

% CQ9 (Inferensi - Pengecualian Diplomatik): Anggota Fatui yang beraliansi dengan lawan Fatui/rekannya
cq9(Exceptions) :-
    setof(F-P-T, diplomatic_exception(F, P, T), Exceptions).