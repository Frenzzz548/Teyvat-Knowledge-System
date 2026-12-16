
% ============================================================
% Teyvat Knowledge System
% SWI-Prolog Inference Rules
% ============================================================

% 1. Class Properties

vision_exempt_class(C) :-
    node_property(C, exempt_from_vision, true).

default_needs_vision(C) :-
    node_property(C, default_needs_vision, true).


% 2. Inheritance

is_subclass(Sub, Super) :-
    subclass_of(Sub, Super).

is_subclass(Sub, Super) :-
    subclass_of(Sub, Mid),
    is_subclass(Mid, Super).

is_a(Ind, Class) :-
    instance_of(Ind, Class).

is_a(Ind, Class) :-
    instance_of(Ind, Sub),
    is_subclass(Sub, Class).


% 3. Transitivity

superior_of(Sub, Sup) :-
    reports_to(Sub, Sup).

superior_of(Sub, Sup) :-
    reports_to(Sub, Mid),
    superior_of(Mid, Sup).


% 4. Default and Exception

exempt_from_vision(Char) :-
    is_a(Char, Class),
    vision_exempt_class(Class).

wields_without_vision(Char) :-
    wields_element(Char, _),
    \+ uses_power_source(Char, vision).


% 5. Symmetric Relationships

region_link(A, B) :-
    connected_to(A, B).

region_link(A, B) :-
    connected_to(B, A).

allied(A, B) :-
    allied_with(A, B).

allied(A, B) :-
    allied_with(B, A).

element_reaction(E1, E2, R) :-
    reacts_with(E1, E2, R).

element_reaction(E1, E2, R) :-
    reacts_with(E2, E1, R).


% 6. Incomplete Information and Closed World Assumption

no_recorded_power_source(Char) :-
    is_a(Char, character),
    \+ uses_power_source(Char, _).

vulnerable_to_vision_hunt(Char) :-
    is_a(Char, character),
    from_region(Char, inazuma),
    uses_power_source(Char, vision),
    \+ exempt_from_vision(Char).


% 7. Region Pathfinding

region_path(Start, End, Path) :-
    region_path_dfs(Start, End, [Start], RevPath),
    reverse(RevPath, Path).

region_path_dfs(End, End, Visited, Visited).

region_path_dfs(Current, End, Visited, Path) :-
    region_link(Current, Next),
    \+ member(Next, Visited),
    region_path_dfs(Next, End, [Next | Visited], Path).


% 8. Shortest Region Path

shortest_region_path(Start, End, ShortestPath, MinHops) :-
    findall(
        Len-P,
        (
            region_path(Start, End, P),
            length(P, L),
            Len is L - 1
        ),
        Pairs
    ),
    Pairs \= [],
    keysort(Pairs, [MinHops-_ | _]),
    member(MinHops-ShortestPath, Pairs).


% 9. Alliance Pathfinding

alliance_path(Start, End, MaxHops, Path) :-
    alliance_path_dfs(
        Start, End, MaxHops, [Start], RevPath
    ),
    reverse(RevPath, Path).

alliance_path_dfs(End, End, _, Visited, Visited).

alliance_path_dfs(Current, End, MaxHops, Visited, Path) :-
    MaxHops > 0,
    allied(Current, Next),
    \+ member(Next, Visited),
    NextHops is MaxHops - 1,
    alliance_path_dfs(
        Next, End, NextHops, [Next | Visited], Path
    ).


% 10. Direct and Faction-based Conflict

hostile_pair(A, B) :-
    opposes(A, B).

hostile_pair(A, B) :-
    opposes(B, A).

hostile_pair(A, B) :-
    belongs_to(B, Faction),
    (opposes(A, Faction); opposes(Faction, A)).

hostile_pair(A, B) :-
    belongs_to(A, Faction),
    (opposes(B, Faction); opposes(Faction, B)).


% 11. Multi-condition Reasoning

cross_region_synergy(C1, C2, Reaction) :-
    from_region(C1, R1),
    from_region(C2, R2),
    R1 \= R2,
    C1 @< C2,
    wields_element(C1, E1),
    wields_element(C2, E2),
    element_reaction(E1, E2, Reaction),
    \+ hostile_pair(C1, C2).


% 12. Diplomatic Exception

diplomatic_exception(FatuiChar, Partner, ConflictTarget) :-
    belongs_to(FatuiChar, fatui),
    allied(FatuiChar, Partner),
    (
        opposes(Partner, fatui),
        ConflictTarget = fatui
    ;
        belongs_to(OtherFatui, fatui),
        OtherFatui \= FatuiChar,
        opposes(Partner, OtherFatui),
        ConflictTarget = OtherFatui
    ).


% 13. Bounded Region Path - CQ10

region_path_bounded(Start, End, MaxHops, Path) :-
    region_path_bounded_dfs(
        Start, End, MaxHops, [Start], ReversePath
    ),
    reverse(ReversePath, Path).

region_path_bounded_dfs(End, End, _, Visited, Visited).

region_path_bounded_dfs(Current, End, Max, Visited, Path) :-
    Max > 0,
    region_link(Current, Next),
    \+ member(Next, Visited),
    NewMax is Max - 1,
    region_path_bounded_dfs(
        Next, End, NewMax, [Next | Visited], Path
    ).


% 14. First Region Path - CQ11

first_region_path(Start, End, Path, Hops) :-
    once(region_path(Start, End, Path)),
    length(Path, L),
    Hops is L - 1.
