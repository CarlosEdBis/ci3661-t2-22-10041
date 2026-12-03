% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 1: prelaciones
%  Nombre: Carlos Bisogno
%  Carnet: 22-10041
% =====================================================================
:- encoding(utf8).
:- dynamic prela/2.     % para que las pruebas puedan agregar un ciclo

% ------------------------------------------------- hechos (no los cambies)
% prela(A, B): la materia A prela a la materia B, es decir, hay que
% aprobar A antes de poder inscribir B.
prela(ma1111, ma1112).
prela(ma1111, ci2525).
prela(ci2525, ci2526).
prela(ci2525, ci2611).
prela(ci2526, ci2527).
prela(ci2611, ci2612).
prela(ci2612, ci2613).
prela(ci2612, ci3641).
prela(ci2613, ci3661).
prela(ci3641, ci3661).
prela(ci3641, ci3725).
prela(ci2527, ci3725).
prela(ci2613, ci3825).
prela(ci3725, ci4721).

% ------------------------------------------------- tus predicados

% prelacion_total(?A, ?B): A prela directa o indirectamente a B.
prelacion_total(A, B) :-
    prela(A, B).
prelacion_total(A, B) :-
    prela(A, C),
    prelacion_total(C, B).


% cadena(?A, ?B, ?Camino): Camino es una cadena de prelaciones directas de A a B.
cadena(A, B, [A, B]) :-
    prela(A, B).
cadena(A, B, [A|Camino]) :-
    prela(A, C),
    cadena(C, B, Camino).


% no_miembro(+X, +Lista): X no es identico a ninguno de los elementos de Lista.
no_miembro(_, []).
no_miembro(X, [Y|Ys]) :-
    X \== Y,
    no_miembro(X, Ys).


% cadena_segura(+A, ?B, ?Camino): Camino es una cadena de A a B sin materias repetidas.
cadena_segura(A, B, Camino) :-
    cadena_segura_aux(A, B, [A], Camino).


% cadena_segura_aux(+Actual, ?B, +Visitadas, ?Camino): Camino va de Actual a B sin repetir Visitadas.
cadena_segura_aux(A, B, Visitadas, [A, B]) :-
    prela(A, B),
    no_miembro(B, Visitadas).
cadena_segura_aux(A, B, Visitadas, [A|Camino]) :-
    prela(A, C),
    no_miembro(C, Visitadas),
    cadena_segura_aux(C, B, [C|Visitadas], Camino).
