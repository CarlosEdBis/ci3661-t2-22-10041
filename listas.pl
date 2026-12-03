% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 3: compresión de listas
%  Nombre: Carlos Bisogno
%  Carnet: 22-10041
% =====================================================================
:- encoding(utf8).

% comprimir(+Lista, ?Comprimida): codifica cada corrida de iguales como Elemento-Cantidad.
comprimir([], []).
comprimir([X|Xs], [X-N|Cs]) :-
    contar_corrida(Xs, X, 1, N, Resto),
    comprimir(Resto, Cs),
    distinta_siguiente(X, Resto).

% contar_corrida(?Lista, +Elemento, +Cantidad, ?Total, ?Resto): cuenta una corrida inicial.
contar_corrida([], _, N, N, []).
contar_corrida([Y|Ys], X, N, N, [Y|Ys]) :-
    X \== Y.
contar_corrida([Y|Ys], X, N0, N, Resto) :-
    X = Y,
    N1 is N0 + 1,
    contar_corrida(Ys, X, N1, N, Resto).

% distinta_siguiente(+Elemento, +Resto): el primer elemento de Resto difiere del anterior.
distinta_siguiente(_, []).
distinta_siguiente(X, [Y|_]) :-
    X \== Y.

% expandir(+Comprimida, ?Lista): reconstruye la lista codificada con cantidades positivas.
expandir([], []).
expandir([X-N|Cs], Lista) :-
    N > 0,
    repetir(X, N, Corrida),
    expandir(Cs, Resto),
    append(Corrida, Resto, Lista).

% repetir(+Elemento, +Cantidad, ?Lista): Lista contiene Cantidad copias consecutivas de Elemento.
repetir(_, 0, []).
repetir(X, N, [X|Xs]) :-
    N > 0,
    N1 is N - 1,
    repetir(X, N1, Xs).
