% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 2: base de datos académica
%  Nombre: Carlos Bisogno
%  Carnet: 22-10041
% =====================================================================
:- encoding(utf8).

% ------------------------------------------------- hechos (no los cambies)
% dicta(Profesor, Materia)
dicta(leonardo, ci3661).
dicta(kazuko,   ci3725).
dicta(kazuko,   ci2613).
dicta(junko,    ma1111).

% cursa(Estudiante, Materia): el estudiante está o estuvo inscrito.
cursa(madoka, ma1111).
cursa(madoka, ci2613).
cursa(madoka, ci3661).
cursa(homura, ci2613).
cursa(homura, ci3725).
cursa(homura, ci3661).
cursa(sayaka, ci2613).
cursa(sayaka, ci3661).
cursa(kyoko,  ma1111).
cursa(kyoko,  ci3725).
cursa(mami,   ci3725).

% nota(Estudiante, Materia, Nota), sobre 100. Se aprueba con 50 o más.
nota(madoka, ma1111, 77).
nota(madoka, ci2613, 62).
nota(homura, ci2613, 98).
nota(homura, ci3725, 91).
nota(sayaka, ci2613, 41).
nota(kyoko,  ma1111, 35).
nota(kyoko,  ci3725, 48).
nota(mami,   ci3725, 85).
% Las demás inscripciones todavía no tienen nota (se están cursando).

% requisitos(Materia, Lista): las prelaciones directas de cada materia.
requisitos(ci3661, [ci2613, ci3641]).
requisitos(ci3725, [ci3641, ci2527]).
requisitos(ci3825, [ci2613]).
requisitos(ma1112, [ma1111]).
requisitos(ci2525, [ma1111]).

% ------------------------------------------------- Problema 2

% profesor_de(?Profesor, ?Estudiante): Profesor da o dio clases a Estudiante en alguna materia.
profesor_de(P, E) :-
    dicta(P, M),
    cursa(E, M).


% aprobado(?Estudiante, ?Materia): Estudiante cursa o cursó Materia y obtuvo nota aprobatoria.
aprobado(E, M) :-
    cursa(E, M),
    nota(E, M, N),
    N >= 50.


% aplazado(?Estudiante): Estudiante tiene una nota reprobatoria en alguna materia.
aplazado(E) :-
    nota(E, _, N),
    N < 50.


% aprobo_todas(?Estudiante, +Materias): Estudiante aprobó cada materia de Materias.
aprobo_todas(_, []).
aprobo_todas(E, [M|Ms]) :-
    aprobado(E, M),
    aprobo_todas(E, Ms).


% puede_inscribir(?Estudiante, ?Materia): Estudiante aprobó todos los requisitos registrados de Materia.
puede_inscribir(E, M) :-
    requisitos(M, Ms),
    aprobo_todas(E, Ms).


% companeros(?E1, ?E2): E1 y E2 son estudiantes distintos con alguna materia cursada en común.
companeros(E1, E2) :-
    cursa(E1, M),
    cursa(E2, M),
    E1 \== E2.
