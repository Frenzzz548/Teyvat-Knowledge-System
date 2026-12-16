% CQ1 - Direct Facts
% Karakter dari Natlan beserta elemennya.

cq1(Results) :-
    setof(C-E, (
        from_region(C, natlan),
        wields_element(C, E)
    ), Results).


% CQ2 - Inheritance
% Seluruh individu dalam kategori divine_being.

cq2(Results) :-
    setof(C, is_a(C, divine_being), Results).

cq2_detail(C, Class) :-
    instance_of(C, Class),
    (
        Class = divine_being;
        is_subclass(Class, divine_being)
    ).


% CQ3 - Transitivity
% Atasan langsung dan tidak langsung.

cq3(Char, Superiors) :-
    setof(S, superior_of(Char, S), Superiors).

cq3_detail(C, S, 1) :-
    reports_to(C, S).

cq3_detail(C, S, H) :-
    reports_to(C, M),
    cq3_detail(M, S, H0),
    H is H0 + 1.


% CQ4 - Default and Exception
% Pengguna elemen tanpa Vision.

cq4(Results) :-
    setof(C, wields_without_vision(C), Results).

cq4_detail(C, Sources, Type) :-
    setof(X, wields_without_vision(X), Chars),
    member(C, Chars),
    findall(P, uses_power_source(C, P), Raw),
    sort(Raw, Sources),
    (
        (
            is_a(C, E),
            vision_exempt_class(E),
            Type = class_exception(E)
        );
        (
            \+ exempt_from_vision(C),
            Type = individual_exception
        )
    ).


% CQ10 - Traversal Comparison
% Semua rute maksimal 4 hop dari Mondstadt ke Liyue.

cq10(Paths) :-
    setof(
        H-P,
        L^(
            region_path_bounded(mondstadt, liyue, 4, P),
            length(P, L),
            H is L - 1
        ),
        Paths
    ).


% CQ11 - DFS vs BFS
% Jalur pertama dari Inazuma menuju Celestia.

cq11(Path, Hops) :-
    first_region_path(inazuma, celestia, Path, Hops).
