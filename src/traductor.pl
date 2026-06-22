%Este fichero contiene los predicados necesarios para la traducción de una oración al idioma inglés dada su estructura sintáctica.
:- ['draw.pl'].
:- ['diccionario_esp.pl']. 
:- ['diccionario_eng.pl'].
%Definición de los símbolos terminales (tanto en español como en inglés)
nombre_propio(esp, np(X)) --> [X],{np(X, _)}.
nombre_propio(eng, np(X)) --> [Y],{np(X, Y)}.
nombre(esp, n(X)) --> [X],{n(X, _)}.
nombre(eng, n(X)) --> [Y],{n(X, Y)}.
verbo(esp, v(X)) --> [X],{v(X, _)}.
verbo(eng, v(X)) --> [Y],{v(X, Y)}.
adjetivo(esp, adj(X)) --> [X],{adj(X, _)}.
adjetivo(eng, adj(X)) --> [Y],{adj(X, Y)}.
determinante(esp, det(X)) --> [X],{det(X, _)}.
determinante(eng, det(X)) --> [Y],{det(X, Y)}.
conjuncion(esp, conj(X)) --> [X],{conj(X, _)}.
conjuncion(eng, conj(X)) --> [Y],{conj(X, Y)}.
preposicion(esp, prep(X)) --> [X],{prep(X, _)}.
preposicion(eng, prep(X)) --> [Y],{prep(X, Y)}.
adverbio(esp, adv(X)) --> [X],{adv(X, _)}.
adverbio(eng, adv(X)) --> [Y],{adv(X, Y)}.
pronombre(esp, pro(X)) --> [X],{pro(X, _)}.
pronombre(eng, pro(X)) --> [Y],{pro(X, Y)}.
infinitivo(esp, inf(X)) --> [X],{inf(X, _)}.
infinitivo(eng, inf(X)) --> [Y],{inf(X, Y)}.



%---PREDICADOS AUXILIARES---
% Predicado que dada la lista que contiene las palabras de la frase traducida, devuelve la frase traducida
% escribir([]).
% escribir([X|Y]):-write(X), write(' '),escribir(Y).
% 
% % Predicado que, dada la estructura de la frase en español, devuelve la frase traducida en inglés
% traducir(eng, X):- oracion(eng, X, Y, []), write('-> Traduccion al ingles'),nl, escribir(Y), !.
% % Predicado que, dada la estructura de la frase en inglés, devuelve la frase traducida en español
% traducir(esp, X):- oracion(esp, X, Y, []), write('-> Traduccion al espanol'),nl, escribir(Y), !.


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
 % Caso base: una lista vacía traduce a lista vacía
 traducir_lista(_, [], []).
 
 % Caso recursivo: traducir palabra a palabra
 traducir_lista(Idioma, [Palabra|Resto], [Traduccion|RestoTraducido]) :-
    traducir_palabra(Idioma, Palabra, Traduccion),
    traducir_lista(Idioma, Resto, RestoTraducido).
 
 % De Español a Inglés
 traducir_palabra(eng, PalEsp, PalEng) :-
     ( np(PalEsp, PalEng)
     ; n(PalEsp, PalEng)
     ; v(PalEsp, PalEng)
     ; det(PalEsp, PalEng)
     ; adj(PalEsp, PalEng)
     ; adv(PalEsp, PalEng)
     ; conj(PalEsp, PalEng)
     ; prep(PalEsp, PalEng)
     ; pro(PalEsp, PalEng)
     ; inf(PalEsp, PalEng)
     ), !.  % Corta para no seguir buscando después de encontrar una
 
 % De Inglés a Español
 traducir_palabra(esp, PalEng, PalEsp) :-
     ( np(PalEsp, PalEng)
     ; n(PalEsp, PalEng)
     ; v(PalEsp, PalEng)
     ; det(PalEsp, PalEng)
     ; adj(PalEsp, PalEng)
     ; adv(PalEsp, PalEng)
     ; conj(PalEsp, PalEng)
     ; prep(PalEsp, PalEng)
     ; pro(PalEsp, PalEng)
     ; inf(PalEsp, PalEng)
     ), !.  % Igual: corta en la primera coincidenciaç


% Predicado principal para listas de palabras normales
invertir_pares_eng([], []).

% Caso cuando encuentra sustantivo seguido de adjetivo
invertir_pares_eng([Sust, Adj|Resto], [Adj, Sust|Resultado]) :-
    n(Sust),        % Verifica si es sustantivo
    adj(Adj),       % Verifica si es adjetivo
    !,              % Corte para evitar backtracking
    invertir_pares_eng(Resto, Resultado).

% Caso para cualquier otra palabra
invertir_pares_eng([X|Resto], [X|Resultado]) :-
    invertir_pares_eng(Resto, Resultado).

    
% Predicado principal para listas de palabras normales
invertir_pares_esp([], []).

% Caso cuando encuentra sustantivo seguido de adjetivo
invertir_pares_esp([Adj, Sust|Resto], [Sust, Adj|Resultado]) :-
    n(_,Sust),        % Verifica si es sustantivo
    adj(_,Adj),       % Verifica si es adjetivo
    !,              % Corte para evitar backtracking
    invertir_pares_esp(Resto, Resultado).

% Caso para cualquier otra palabra
invertir_pares_esp([X|Resto], [X|Resultado]) :-
    invertir_pares_esp(Resto, Resultado).