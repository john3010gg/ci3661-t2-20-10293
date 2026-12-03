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

% expandir(+Comprimida, ?Lista)
% Lista es la lista que se obtiene al reemplazar cada par Elemento-Cantidad
% de Comprimida por Cantidad copias de Elemento; toda Cantidad es positiva.
expandir([], []).
expandir([X-N | C], L) :-
    N > 0,
    repetir(X, N, Copias),
    expandir(C, Resto),
    append(Copias, Resto, L).

% repetir(?X, +N, ?Copias)
% Copias es una lista con exactamente N copias de X (N >= 0).
repetir(_, 0, []).
repetir(X, N, [X | Xs]) :-
    N > 0,
    N1 is N - 1,
    repetir(X, N1, Xs).
