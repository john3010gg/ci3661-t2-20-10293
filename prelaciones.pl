% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 1: prelaciones
%  Nombre: John Garrido
%  Carnet: 20-10293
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

% prelacion_total(?A, ?B)
% A prela a B directa o indirectamente: o A prela directamente a B, o A
% prela directamente a alguna C que a su vez prela (total) a B.
prelacion_total(A, B) :-
    prela(A, B).
prelacion_total(A, B) :-
    prela(A, C),
    prelacion_total(C, B).

% cadena(?A, ?B, ?Camino)
% Camino es una lista que empieza en A, termina en B y en la que cada
% materia prela directamente a la siguiente.
cadena(A, B, [A, B]) :-
    prela(A, B).
cadena(A, B, [A | Resto]) :-
    prela(A, C),
    cadena(C, B, Resto).

% no_miembro(+X, +Lista)
% El átomo X no es (no es idéntico a) ningún elemento de la lista Lista.
no_miembro(_, []).
no_miembro(X, [Y | Ys]) :-
    X \== Y,
    no_miembro(X, Ys).

% cadena_segura(+A, ?B, ?Camino)
% Camino es una cadena de prelaciones directas de A a B en la que ninguna
% materia aparece dos veces (por eso no hay caminos de una materia a sí misma).
cadena_segura(A, B, Camino) :-
    cadena_visitadas(A, B, [A], Camino).

% cadena_visitadas(+A, ?B, +Visitadas, ?Camino)
% Camino es una cadena sin repeticiones de A a B cuyas materias, salvo A,
% no están en Visitadas (las materias que ya están en el camino).
cadena_visitadas(A, B, Visitadas, [A, B]) :-
    prela(A, B),
    no_miembro(B, Visitadas).
cadena_visitadas(A, B, Visitadas, [A | Resto]) :-
    prela(A, C),
    no_miembro(C, Visitadas),
    cadena_visitadas(C, B, [C | Visitadas], Resto).
