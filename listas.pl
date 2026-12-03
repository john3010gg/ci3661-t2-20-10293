% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 3: compresión de listas
%  Nombre: John Garrido
%  Carnet: 20-10293
% =====================================================================
:- encoding(utf8).

% comprimir(+Lista, ?Comprimida)
% Comprimida es la codificación por longitud de corridas de Lista: cada
% corrida de elementos iguales consecutivos es un par Elemento-Cantidad.
comprimir([], []).
comprimir([X | Xs], [X-N | C]) :-
    corrida(X, Xs, 1, N, Resto),
    comprimir(Resto, C).

% corrida(+X, +Lista, +Acum, -N, -Resto)
% Lista está formada por N-Acum copias de X seguidas de Resto, y Resto no
% empieza con X (es decir, la corrida de X termina justo antes de Resto).
corrida(_, [], N, N, []).
corrida(X, [Y | Ys], Acum, N, Resto) :-
    X == Y,
    Acum1 is Acum + 1,
    corrida(X, Ys, Acum1, N, Resto).
corrida(X, [Y | Ys], N, N, [Y | Ys]) :-
    X \== Y.

