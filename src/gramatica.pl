%Este fichero contiene los predicados necesarios para analizar sintácticamente la oración introducida por el usuario
:- ['diccionario_esp.pl']. 
:- ['draw.pl'].
:- ['traductor.pl'].
:- ['descomponer.pl'].

% Variables dinámicas para contar símbolos terminales
:- dynamic nombre_propio_count/1.
:- dynamic nombre_count/1.
:- dynamic verbo_count/1.
:- dynamic verbo_compuesto_count/1.
:- dynamic adjetivo_count/1.
:- dynamic determinante_count/1.
:- dynamic conjuncion_count/1.
:- dynamic preposicion_count/1.
:- dynamic adverbio_count/1.
:- dynamic pronombre_count/1.
:- dynamic infinitivo_count/1.
:- dynamic longitud_frases/1.
:- dynamic total_frases/1.

% Inicialización de contadores
nombre_propio_count(0).
nombre_count(0).
verbo_count(0).
verbo_compuesto_count(0).
adjetivo_count(0).
determinante_count(0).
conjuncion_count(0).
preposicion_count(0).
adverbio_count(0).
pronombre_count(0).
infinitivo_count(0).
longitud_frases(0).
total_frases(0).


%---SÍMBOLOS TERMINALES---
nombre_propio(np(X)) --> [X], {np(X,_)}.
nombre(n(X)) --> [X], {n(X,_)}.
verbo_compuesto(vc(V1, V2)) --> [V1, V2], {v(V1,_), v(V2,_)}.
verbo(v(X)) --> [X], {v(X,_)}.
adjetivo(adj(X)) --> [X], {adj(X,_)}.
determinante(det(X)) --> [X], {det(X,_)}.
conjuncion(conj(X)) --> [X], {conj(X,_)}.
preposicion(prep(X)) --> [X], {prep(X,_)}.
adverbio(adv(X)) --> [X], {adv(X,_)}.
pronombre(pro(X)) --> [X], {pro(X,_)}.
infinitivo(inf(X)) --> [X], {inf(X,_)}.



%---SINTAGMAS---
% Sintagma nominal  
grupo_nominal(gn(D, NP)) --> determinante(D), nombre_propio(NP).
grupo_nominal(gn(N)) --> nombre_propio(N).
grupo_nominal(gn(P)) --> pronombre(P).
grupo_nominal(gn(NA, C, NB)) --> nombre_propio(NA), conjuncion(C), nombre_propio(NB).
grupo_nominal(gn(NA, C, NB)) --> nombre(NA), conjuncion(C), nombre(NB).
grupo_nominal(gn(NP, N, GP)) --> nombre_propio(NP), nombre(N), grupo_preposicional(GP).


grupo_nominal(gn(D, N, N1, GP)) --> determinante(D), nombre(N), nombre(N1), grupo_preposicional(GP).
grupo_nominal(gn(D, N, GP)) --> determinante(D), nombre(N), grupo_preposicional(GP).

grupo_nominal(gn(N, GP)) --> nombre(N), grupo_preposicional(GP).

grupo_nominal(gn(D, N, N1)) --> determinante(D), nombre(N), nombre(N1).

grupo_nominal(gn(D, N)) --> determinante(D), nombre(N).
%grupo_nominal(gn(A, N)) --> adjetivo(A), nombre(N).
%grupo_nominal(gn(A1,A2,  N)) --> adjetivo(A1), adjetivo(A2), nombre(N).

grupo_nominal(gn(GA, N)) --> grupo_adjetival(GA), nombre(N).
grupo_nominal(gn(NP, N)) --> nombre_propio(NP), nombre(N).
grupo_nominal(gn(GA, GP)) --> grupo_adjetival(GA), grupo_preposicional(GP).
%grupo_nominal(gn(D, AV, A, N)) --> determinante(D), adverbio(AV), adjetivo(A), nombre(N).

grupo_nominal(gn(D, GV, GA, N)) --> determinante(D), grupo_adverbial(GV), grupo_adjetival(GA), nombre(N).
grupo_nominal(gn(N)) --> nombre(N).
%% ES NECESARIA LA DE DEBAJO EN INGLES?? CREO QUE NO ...
grupo_nominal(gn(D, N, GA)) --> determinante(D), nombre(N), grupo_adjetival(GA).
%%
%grupo_nominal(gn(D, A, N)) --> determinante(D), adjetivo(A), nombre(N).

grupo_nominal(gn(D, GA, N)) --> determinante(D), grupo_adjetival(GA), nombre(N).
%grupo_nominal(gn(D, A, N, GP)) --> determinante(D), adjetivo(A), nombre(N), grupo_preposicional(GP).

grupo_nominal(gn(D, GA, N, GP)) --> determinante(D), grupo_adjetival(GA), nombre(N), grupo_preposicional(GP).
grupo_nominal(gn(N, GP, GN)) --> nombre(N), grupo_preposicional(GP), grupo_nominal(GN).

grupo_nominal(gn(I, GN)) --> infinitivo(I), grupo_nominal(GN).
grupo_nominal(gn(P)) --> pronombre(P).

% Sintagma nominal compuesto por una estructura de sintagma nominal y una oración subordinada de relativo(la cual también pertenece al SN en sí)
grupo_nominal_compuesto(gn(GN, OSR)) --> grupo_nominal(GN), oracion_subordinada_rel(OSR).

% Sintagma preposicional
grupo_preposicional(gp(P, GV)) --> preposicion(P), grupo_verbal(GV).

grupo_preposicional(gp(P, GN)) --> preposicion(P), grupo_nominal(GN).
grupo_preposicional(gp(P, GA, GN)) --> preposicion(P), grupo_adjetival(GA), grupo_nominal(GN).


% Sintagma adjetival
grupo_adjetival(gadj(A1, A2)) --> adjetivo(A1), adjetivo(A2).
grupo_adjetival(gadj(A)) --> adjetivo(A).
grupo_adjetival(gadj(AV, A)) --> adverbio(AV), adjetivo(A).
grupo_adjetival(gadj(A, C, GA)) --> adjetivo(A), conjuncion(C), grupo_adjetival(GA).

% Sintagma 
grupo_verbal(gv(V, GN)) --> verbo(V), grupo_nominal(GN).
grupo_verbal(gv(V, GN)) --> verbo(V), grupo_nominal_compuesto(GN).
grupo_verbal(gv(I, GN)) --> infinitivo(I), grupo_nominal(GN).
%grupo_verbal(gv(V, A)) --> verbo(V), adjetivo(A).
%grupo_verbal(gv(V, A)) --> verbo(V), adverbio(A).
grupo_verbal(gv(V, GA)) --> verbo(V), grupo_adjetival(GA).
grupo_verbal(gv(V, GA)) --> verbo(V), grupo_adverbial(GA).
grupo_verbal(gv(V, I, GN)) --> verbo(V), infinitivo(I), grupo_nominal(GN).
grupo_verbal(gv(V, GN, GP)) --> verbo(V), grupo_nominal(GN), grupo_preposicional(GP).
grupo_verbal(gv(V, GPA, GPB)) --> verbo(V), grupo_preposicional(GPA), grupo_preposicional(GPB).

grupo_verbal(gv(V, GA, GV)) --> verbo(V), grupo_adverbial(GA), grupo_verbal(GV).
grupo_verbal(gv(V, GPA, GPB)) --> verbo(V), grupo_preposicional(GPA), grupo_preposicional(GPB).
grupo_verbal(gv(V, GP)) --> verbo(V), grupo_preposicional(GP).
grupo_verbal(gv(V, GP, GP2)) --> verbo(V), grupo_preposicional(GP), grupo_preposicional(GP2).
grupo_verbal(gv(P, GV)) --> preposicion(P), grupo_verbal(GV).
grupo_verbal(gv(AV, GV)) --> adverbio(AV), grupo_verbal(GV).
grupo_verbal(gv(V, GA, GN)) --> verbo(V), grupo_adverbial(GA), grupo_nominal(GN).
grupo_verbal(gv(VC, GP, GP2)) --> verbo_compuesto(VC), grupo_preposicional(GP), grupo_preposicional(GP2).
grupo_verbal(gv(VC, GP)) --> verbo_compuesto(VC), grupo_preposicional(GP).
grupo_verbal(gv(VC, GN)) --> verbo_compuesto(VC), grupo_nominal(GN).
%grupo_verbal(gv(VC, A)) --> verbo_compuesto(VC), adverbio(A).
grupo_verbal(gv(VC, GA)) --> verbo_compuesto(VC), grupo_adverbial(GA).
grupo_verbal(gv(VC)) --> verbo_compuesto(VC).
grupo_verbal(gv(V, GV)) --> verbo(V), grupo_verbal(GV).
grupo_verbal(gv(I, GN)) --> infinitivo(I), grupo_nominal(GN).
grupo_verbal(gv(V, I)) --> verbo(V), infinitivo(I).
grupo_verbal(gv(V)) --> verbo(V).

% Sintagma verbal compuesto por una estructura de sintagma verbal y una oración subordinada de relativo(la cual también pertenece al SV en sí)
grupo_verbal_compuesto(gv(GV, OSR)) --> grupo_verbal(GV), oracion_subordinada_rel(OSR).

% Sintagma adverbial 
grupo_adverbial(gadv(A)) --> adverbio(A).

grupo_adverbial(gadv(A, GP)) --> adverbio(A), grupo_preposicional(GP).



%---ORACIONES---
% Una oración puede ser una oración simple o una oración compuesta 
oracion(X, L, []):- oracion_simple(X, L, []), !.
oracion(X, L, []):- oracion_compuesta(X, L, []), !.

% Una oración simple estará compuesta por un sintagma nominal y un sintagma verbal (a modo de sujeto y predicado) o solamente por un sintagma verbal (predicado) 
oracion_simple(os(GN, GV)) --> grupo_nominal(GN), grupo_verbal(GV).
oracion_simple(os(GP, GN, GV)) --> grupo_preposicional(GP),grupo_nominal(GN), grupo_verbal(GV).
oracion_simple(os(GV)) --> grupo_verbal(GV).

% Una oración coordinada son dos oraciones simples unidas por una conjuncion.
oracion_coordinada(oc(OSP, C, OSS)) --> oracion_simple(OSP), conjuncion(C), oracion_simple(OSS).
oracion_coordinada(oc(OSP, C, GN)) --> oracion_simple(OSP), conjuncion(C), grupo_nominal(GN).
%oracion_coordinada(oc(OSP, P, OSS)) --> oracion_simple(OSP), pronombre(P), oracion_simple(OSS).

%Una oración subordinada de relativo siempre va precedida por el pronombre relativo que y por una estructura de oración simple (definida previamente)
oracion_subordinada_rel(or(ProRel, OC)) --> pronombre(ProRel), oracion_compuesta(OC).
oracion_subordinada_rel(or(ProRel, OR)) --> pronombre(ProRel), oracion_simple(OR).

%Una oración se considera compuesta cuando aparece al menos una oración subordinada de relativo o una coordinada
%Una oración compuesta puede ser una simple oración coordinada
oracion_compuesta(ocm(OC)) --> oracion_coordinada(OC).
oracion_compuesta(ocm(GN)) --> grupo_nominal_compuesto(GN). %----------------------------------------------------------------- revisar orden

%Una oración compuesta puede ser dos oraciones coordinadas unidas por una conjunción
oracion_compuesta(ocm(OC1, C, OC2)) --> oracion_coordinada(OC1), conjuncion(C), oracion_coordinada(OC2).
%Una oración compuesta puede ser una oración coordinada seguida de una conjunción y otra oración compuesta
oracion_compuesta(ocm(OCD, C, OCM)) --> oracion_coordinada(OCD), conjuncion(C), oracion_compuesta(OCM).
%Una oración compuesta puede ser una oración simple seguida de una conjunción y otra oración compuesta
oracion_compuesta(ocm(OS, C, OC)) --> oracion_simple(OS), conjuncion(C), oracion_coordinada(OC).
%Una oración compuesta puede ser un grupo nominal (con una oración subordinada dentro del mismo) seguido de un grupo verbal
oracion_compuesta(ocm(GN, GV)) --> grupo_nominal_compuesto(GN), grupo_verbal(GV).
%La oración subordinada de relativo también puede estar en el grupo verbal el cual puede tener un sujeto (grupo nominal) o no
oracion_compuesta(ocm(GN, GV)) --> grupo_nominal(GN),  grupo_verbal_compuesto(GV).
oracion_compuesta(ocm(GV)) --> grupo_verbal_compuesto(GV).
%Las oraciones subordinadas también pueden aparecer tanto en el grupo nominal como en el verbal
oracion_compuesta(ocm(GN, GV)) --> grupo_nominal_compuesto(GN),  grupo_verbal_compuesto(GV).
oracion_compuesta(ocm(OSR, OS)) --> oracion_subordinada_rel(OSR),  oracion_simple(OS).


%---PREDICADOS AUXILIARES---
%Predicado que devuelve la oración introducida sin las comas ya que no nos hacen falta para estudiar la estructura de la oración según nuestra definición gramatical
quitarComas([], []).
%En el caso de que la cabeza sea una coma devolvemos la cola
quitarComas([X|Y], NL):-
    X = ',',
    quitarComas(Y,NL).
%En el caso de que la cabeza no sea una coma devolvemos una lista fromada por esa cabeza y la cola con las comas quitadas
quitarComas([X|Y],NL):-
    X \= ',',
    quitarComas(Y,NL2),
    NL = [X|NL2].


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%Predicado al que se debe llamar para hacer todas las tareas definidas (análisis, descomposición y traducción de la oración)
analizar(L, X) :-
    quitarComas(L, NL),
    write('Frase sin comas: '), write(NL), nl,

    % contamos numero de tipos de palabras en la oración
    contar(NL),

    % Obtener la longitud de la frase
    length(NL, Longitud), % Obtiene la longitud de la lista de palabras

    % Actualizar los contadores dinámicos
    longitud_frases(LongitudAnterior), % Recuperar la longitud actual
    NuevoLongitud is LongitudAnterior + Longitud, % Sumar la longitud actual
    retract(longitud_frases(LongitudAnterior)), % Eliminar el valor anterior
    assertz(longitud_frases(NuevoLongitud)), % Guardar el nuevo valor de longitud_frases

    total_frases(TotalAnterior), % Recuperar el total de frases procesadas
    NuevoTotal is TotalAnterior + 1, % Sumar 1 al total de frases
    retract(total_frases(TotalAnterior)), % Eliminar el valor anterior
    assertz(total_frases(NuevoTotal)), % Guardar el nuevo valor de total_frases
    
    % Detectar el idioma de la entrada
    detectar_idioma(NL, Idioma),
    
    % Si el idioma es español, traducirlo a inglés
    (   Idioma = esp
    ->  write('Idioma detectado: Espa\xD1\ol, traduciendo...'), nl,
        traducir_lista(esp, NL, Traducida), % Traducir al inglés
        write('Frase traducida a ingl\xE9s: '), write(Corregida), nl,
        detectar_idioma(Traducida, eng), % Detectar que la frase ahora está en inglés
        oracion(X, Traducida, []), % Analizar la frase traducida
        draw(X), % Dibujar el árbol
        descomponer(X), nl
    ;   % Si ya es inglés, se analiza directamente
        write('Idioma detectado: Ingl\xE9s, analizando...'), nl,
        oracion(X, NL, []), % Analizar la frase en inglés
        write('Oracion: '), write(X), nl,
        draw(X), % Dibujar el árbol
        descomponer(X), nl
    ),
    % imprimimos los contadores y reiniciarlos
    imprimir_contadores, nl,write("Longitud de la frase analizada --- "),write(Longitud), nl, write("Total frases analizadas --- "), write(NuevoTotal), nl, reiniciar_contadores
    .

detectar_idioma([Palabra1, Palabra2|_], eng) :-
    ( np(Palabra1, _) ; n(Palabra1, _) ; v(Palabra1, _) ; det(Palabra1, _) ; adj(Palabra1, _) ; adv(Palabra1, _) ; conj(Palabra1, _) ; prep(Palabra1, _) ; pro(Palabra1, _) ; inf(Palabra1, _) ),
    ( np(Palabra2, _) ; n(Palabra2, _) ; v(Palabra2, _) ; det(Palabra2, _) ; adj(Palabra2, _) ; adv(Palabra2, _) ; conj(Palabra2, _) ; prep(Palabra2, _) ; pro(Palabra2, _) ; inf(Palabra2, _) ),
    !.

detectar_idioma([Palabra1, Palabra2|_], esp) :-
    ( np(_, Palabra1) ; n(_, Palabra1) ; v(_, Palabra1) ; det(_, Palabra1) ; adj(_, Palabra1) ; adv(_, Palabra1) ; conj(_, Palabra1) ; prep(_, Palabra1) ; pro(_, Palabra1) ; inf(_, Palabra1) ),
    ( np(_, Palabra2) ; n(_, Palabra2) ; v(_, Palabra2) ; det(_, Palabra2) ; adj(_, Palabra2) ; adv(_, Palabra2) ; conj(_, Palabra2) ; prep(_, Palabra2) ; pro(_, Palabra2) ; inf(_, Palabra2) ),
    !.

detectar_idioma([_], _) :- % Si solo hay una palabra, intentar detectar basado en ella
    detectar_idioma([_], _). % Llamada a la versión original (si la mantienes) o falla.

detectar_idioma([], _) :- % Si la lista está vacía, falla.
    fail.

analizar_y_traducir :-
    % Lista de frases corregidas
    Frases = [
        %['PABLO', 'eats', 'paella'],
        %['JOSE', 'is', 'brunette', 'and', 'MARIA', 'is', 'tall'],
        ['JOS\xC9', 'es', 'moreno', 'y', 'MAR\xCD\A', 'es', 'alta'],
        ['JOS\xC9', 'estudia', 'Filosof\xED\a', ',', 'pero', 'MAR\xCD\A', 'estudia', 'Derecho'],
        ['MAR\xCD\A', 'toma', 'un', 'caf\xE9', 'mientras', 'JOS\xC9', 'recoge', 'la', 'mesa'],
        ['JOS\xC9', 'toma', 'caf\xE9', 'y', 'lee', 'el', 'peri\xF3\dico'],
        ['JOS\xC9', 'y', 'H\xC9\CTOR', 'comen', 'patatas', 'fritas', 'y', 'beben', 'cerveza'],
        %['JOSE','and','HECTOR','eat','fried','potatoes','and','drink','beer'],
        ['JOS\xC9', 'come', 'patatas', 'fritas', ',', 'pero', 'MAR\xCD\A', 'prefiere', 'paella', ',', 'aunque', 'H\xC9\CTOR', 'toma', 'caf\xE9', 'e', 'IRENE', 'lee', 'una', 'novela'],
        ['IRENE', 'canta', 'y', 'salta', 'mientras', 'JOS\xC9', 'estudia'],
        ['H\xC9CTOR', 'come', 'patatas', 'fritas', 'y', 'bebe', 'zumo', 'mientras', 'JOS\xC9', 'canta', 'y', 'salta', ',', 'aunque', 'MAR\xCDA', 'lee', 'una', 'novela'],
        ['JOS\xC9', ',', 'que', 'es', '\xE1\|gil', ',', 'escala', 'en', 'el', 'roc\xF3\dromo', 'por', 'las', 'tardes'],
        ['JOS\xC9', ',', 'que', 'es', 'muy', 'delicado', ',', 'come', 'solamente', 'manzanas', 'rojas'],
        ['El', 'procesador', 'de', 'textos', ',', 'que', 'es', 'una', 'herramienta', 'bastante', 'potente', ',', 'sirve', 'para', 'escribir', 'documentos'],
        ['El', 'procesador', 'de', 'textos', 'es', 'una', 'herramienta', 'muy', 'potente', 'que', 'sirve', 'para', 'escribir', 'documentos', ',', 'pero', 'es', 'bastante', 'lento'],
        ['El', 'rat\xF3n', 'que', 'caz\xF3', 'el', 'gato', 'era', 'gris'],
        ['El', 'hombre', 'que', 'vimos', 'ayer', 'era', 'mi', 'vecino']
    ],

    % Llamar a la función analizar para cada frase
    maplist(analizar, Frases).

analizar_frases :-
    Frases = [
        ['JOSE','is','dark','and','MARIA','is','tall'],
        ['JOSE','is','studying','philosophy','but','MARY','is','studying','law'],
        ['MARY','drinks','coffee','while','JOSEPH','clears','the','table'],
        ['JOSE','drinks','coffee','and','reads','the','newspaper'],
        ['JOSE','and','HECTOR','eat','french','fries','and','drink','beer'],
        ['JOSE','eats','french','fries','but','MARY','prefers','paella','although','HECTOR','drinks','coffee','and','IRENE','reads','a','novel'],
        ['IRENE','sings','and','jumps','while','JOSE','studies'], 
        ['HECTOR','eats','french','fries','and','drinks','juice','while','JOSE','sings','and','jumps','although','MARY','reads','a','novel'],
        ['JOSE','who','is','agile','climbs','on','the','climbing','wall','in','the','afternoons'],
        ['JOSEPH','who','is','very','delicate','eats','only','red','apples'],       
        ['The','word','processor','which','is','a','very','powerful','tool','is','used','to','write','documents'],
        ['the','word','processor','is','a','very','powerful','tool','for','writing','documents','but','it','is','quite','slow'],
        ['the','mouse','that','caught','the','cat','was','gray'],
        ['The','man','we', 'saw','yesterday','was','my','neighbor']
    ],
    % Llamar a la función analizar para cada frase
    maplist(analizar, Frases).

    


analizar_banco :-
    Frases = [    
        ['The', 'vision', 'for', 'CANADA', 'needs', 'to', 'include', 'fiscal', 'responsibility', 'something', 'the', 'liberals', 'have', 'lacked'],
        ['The', 'economist', 'is', 'a', 'globally', 'trusted', 'source', 'for', 'fact-checked', 'reporting', 'and', 'analysis'],
        ['The','capital','of','Guangdong','province','in','the','south','of','the','country','is','a','major','manufacturing','center'],
        ['We','are','never','going','to_be','influenced','by','any','political','pressure'],
        ['The', 'global', 'economy', 'showed', 'surprising', 'resilience', 'during', 'the', 'severe', 'shocks', 'of', 'the', 'past', 'four', 'years', 'and', 'still', 'bears', 'significant', 'scars'],
        ['These', 'declines', 'do', 'not', 'mean', 'that', 'the', 'risk', 'of', 'recession', 'has', 'disappeared'],
        ['The', 'plan', 'for', 'EUROPE', 'needs', 'to', 'address', 'structural', 'reform'],
        ['The', 'Federal Reserve', 'is', 'a', 'highly', 'influential', 'player', 'in', 'interest-rate', 'decisions', 'and', 'inflation'],
        ['Spaniards', 'want', 'to', 'reduce', 'the', 'inequality', 'gap', 'and', 'improve', 'the', 'pensions', 'system'],
        ['The', 'increase', 'highlights', 'the', 'persistent', 'disparities', 'in', 'bilateral', 'trade', 'which', 'have', 'continued', 'to', 'worsen', 'since', 'the', 'start', 'of', 'the', '21st', 'century'],
        %11:
        ['Global', 'inflation', 'persists', 'despite', 'Central Bank', 'actions'],
        ['The', 'economy', 'is', 'growing', 'slower', 'than', 'last', 'year'],
        ['Unemployment', 'has', 'gone', 'down', 'but', 'many', 'jobs', 'pay', 'less'],
        ['Companies', 'are', 'cutting', 'jobs', 'to', 'save', 'money'],
        ['The', 'country', 'exports', 'increased', 'during', 'the', 'last', 'months'],
        ['The', 'Fed', 'may', 'not', 'be', 'talking', ',', 'but', 'silence', 'does', 'not', 'mean', 'inaction'],
        ['This', 'score', 'marks', 'a', 'significant', 'deviation', 'from', 'the', 'behavior', 'of', 'smaller', 'holders', ',', 'who', 'are', 'leaning', 'toward', 'distribution'],
        ['the', 'regulator', 'has', 'defended', 'its', 'strict', 'policies'],            
        ['The', 'reduction', 'is', '0.2', 'percentage', 'points', 'for', 'the', 'eurozone', ',', 'and', 'is', '0.4', 'percentage', 'points', 'for', 'the', 'European Union'],
        ['The', 'unpredictability', 'with which', 'these', 'measures', 'have been', 'implemented', ',' , 'has', 'a', 'negative', 'impact', 'on', 'economic', 'activity'],
        %21:
        ['The', 'IMF', 'is', 'calling', 'for', 'more', 'predictability', 'and', 'stability', 'in', 'trade', 'policy'],
        ['It', 'also', 'admits', 'that', 'central', 'banks', 'face', 'a', 'dilemma', 'between', 'containing', 'prices'],        
        ['The', 'Vix index', 'fell', 'on', 'tuesday', 'from', 'the', 'highs', 'of', 'recent', 'days', 'and', 'dropped', 'to', '43', 'points'],
        ['This', 'is', 'another', 'unmistakable', 'sign', 'of', 'concern', 'among', 'investors', 'about', 'the', 'eventual', 'slowdown', 'in', 'the', 'U.S.', 'economy'],        
        ['on','Monday', 'the', 'White House', 'made', 'public', 'extensive', 'reflections'],        
        ['Trump', 'was', 'the', 'first', 'president', 'to', 'destroy', 'jobs', 'and', 'seems', 'very', 'proud', 'of', 'this', 'terrible', 'situation'],
        ['Public', 'companies', 'are', 'grappling', 'with', 'mounting', 'losses', 'from', 'their', 'Bitcoin (BTC)', 'reserve', 'strategies'],
        ['The', 'week', 'opened', 'on', 'a', 'grim', 'note', 'for', 'the', 'cryptocurrency', 'market'],        
        ['The', 'economist', 'further', 'predicted', 'that', 'the', 'Bitcoin', 'strategy', 'could', 'lead', 'to', 'its', 'downfall'],
        ['She','agreed',',','but','the','trade','battle','escalated'],
        %31:
        ['TRUMPS','policies','are','affecting','the','world',',','and','we','are','at','a','low','point'],
        ['Others','have','remained','silent','or','cancelled','contracts'],            
        ['A', 'pair', 'of', 'German', 'visitors', 'who', 'import', 'household_appliances', 'and', 'declined', 'to_give', 'their', 'names'],
        ['We', 'are', 'entering', 'a', 'new', 'era', 'as', 'the', 'global', 'economic', 'system'],
        ['She', 'leads', 'the', 'way', 'to', 'the', 'workshops', ',', 'where', 'the', 'whir', 'of', 'sewing', 'machines', 'can', 'be', 'heard'],
        ['GUANGZHOU', 'feels', 'the', 'pain', 'of', 'the', 'trade', 'war', 'but', 'challenges', 'TRUMP']
    ],
    % Llamar a la función analizar para cada frase
    maplist(analizar, Frases).


% Predicado auxiliar para llamar a analizar
analizar(Frase) :-
    analizar(Frase, _),
    media_long_frases.


traducir_a_esp(Frase) :-
    write('Frase original: '), write(Frase), nl,
    traducir_lista(eng, Frase, X),
    invertir_pares_esp(X, Y),
    write('Frase traducida: '), write(Y), nl.

traducir_a_ingles(Frase) :-
    write('Frase original: '), write(Frase), nl,
    traducir_lista(esp, Frase, X),
    invertir_pares_eng(X, Y),
    write('Frase traducida: '), write(Y), nl.


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%% CONTAR TIPOS DE PALABRAS %%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

contar([]) :- !. % Caso base: si la lista está vacía, terminamos el contar.
% Caso recursivo: procesamos una palabra y luego contamos el resto de la lista.
contar([Palabra|Resto]) :-
    (   np(Palabra, _) -> (nombre_propio_count(X_nombre_propio), X_nombre_propio1 is X_nombre_propio + 1, retract(nombre_propio_count(X_nombre_propio)), assertz(nombre_propio_count(X_nombre_propio1)))
    ;   n(Palabra, _) -> (nombre_count(X_nombre), X_nombre1 is X_nombre + 1, retract(nombre_count(X_nombre)), assertz(nombre_count(X_nombre1)))
    ;   v(Palabra, _) -> (verbo_count(X_verbo), X_verbo1 is X_verbo + 1, retract(verbo_count(X_verbo)), assertz(verbo_count(X_verbo1)))
    ;   vc(Palabra, _) -> (verbo_compuesto_count(X_verbo_compuesto), X_verbo_compuesto1 is X_verbo_compuesto + 1, retract(verbo_compuesto_count(X_verbo_compuesto)), assertz(verbo_compuesto_count(X_verbo_compuesto1)))
    ;   det(Palabra, _) -> (determinante_count(X_determinante), X_determinante1 is X_determinante + 1, retract(determinante_count(X_determinante)), assertz(determinante_count(X_determinante1)))
    ;   adj(Palabra, _) -> (adjetivo_count(X_adjetivo), X_adjetivo1 is X_adjetivo + 1, retract(adjetivo_count(X_adjetivo)), assertz(adjetivo_count(X_adjetivo1)))
    ;   adv(Palabra, _) -> (adverbio_count(X_adverbio), X_adverbio1 is X_adverbio + 1, retract(adverbio_count(X_adverbio)), assertz(adverbio_count(X_adverbio1)))
    ;   conj(Palabra, _) -> (conjuncion_count(X_conjuncion), X_conjuncion1 is X_conjuncion + 1, retract(conjuncion_count(X_conjuncion)), assertz(conjuncion_count(X_conjuncion1)))
    ;   prep(Palabra, _) -> (preposicion_count(X_preposicion), X_preposicion1 is X_preposicion + 1, retract(preposicion_count(X_preposicion)), assertz(preposicion_count(X_preposicion1)))
    ;   pro(Palabra, _) -> (pronombre_count(X_pronombre), X_pronombre1 is X_pronombre + 1, retract(pronombre_count(X_pronombre)), assertz(pronombre_count(X_pronombre1)))
    ;   inf(Palabra, _) -> (infinitivo_count(X_infinito), X_infinito1 is X_infinito + 1, retract(infinitivo_count(X_infinito)), assertz(infinitivo_count(X_infinito1)))
    ),
    contar(Resto).  % Recursión: procesar el resto de la lista.

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%% REINICIAR CONTADORES %%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Borrar las variables dinámicas y reiniciar a 0
reiniciar_contadores :-
    retractall(nombre_propio_count(_)),
    retractall(nombre_count(_)),
    retractall(verbo_count(_)),
    retractall(verbo_compuesto_count(_)),
    retractall(adjetivo_count(_)),
    retractall(determinante_count(_)),
    retractall(conjuncion_count(_)),
    retractall(preposicion_count(_)),
    retractall(adverbio_count(_)),
    retractall(pronombre_count(_)),
    retractall(infinitivo_count(_)),
    % Reiniciar los contadores a 0
    assert(nombre_propio_count(0)),
    assert(nombre_count(0)),
    assert(verbo_count(0)),
    assert(verbo_compuesto_count(0)),
    assert(adjetivo_count(0)),
    assert(determinante_count(0)),
    assert(conjuncion_count(0)),
    assert(preposicion_count(0)),
    assert(adverbio_count(0)),
    assert(pronombre_count(0)),
    assert(infinitivo_count(0)).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%% IMPRIMIR VALOR DE CONTADORES %%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

imprimir_contadores:-
    nl, write(" --- CONTEO DE TIPOS DE PALABRAS POR ORACION ---"), nl, nl,
    nombre_propio_count(NP), write('Nombres propios---> '), write(NP),
    nombre_count(N), write('  Nombres ---> '), write(N), nl,
    verbo_count(V), write('Verbos: '), write(V), nl,
    verbo_compuesto_count(VC), write('Verbos compuestos: '), write(VC), nl,
    adjetivo_count(A), write('Adjetivos: '), write(A), nl,
    determinante_count(D), write('Determinantes: '), write(D), nl,
    conjuncion_count(C), write('Conjunciones: '), write(C), nl,
    preposicion_count(P), write('Preposiciones: '), write(P), nl,
    adverbio_count(Adv), write('Adverbios: '), write(Adv), nl,
    pronombre_count(Pr), write('Pronombres: '), write(Pr), nl,
    infinitivo_count(I), write('Infinitivos: '), write(I), nl.

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%% MEDIA LONGITUD FRASES %%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

media_long_frases:-
    % Recuperar la longitud total de las frases y el total de frases procesadas
    longitud_frases(LongitudTotal),
    total_frases(TotalFrases),
    
    % Asegurarnos de que no hay división por cero
    (   TotalFrases > 0
    ->  % Calcular la media
        Media is LongitudTotal / TotalFrases,
        write('La media de la longitud de las frases es: '), write(Media), nl
    ;   % Si no se han procesado frases, mostrar un mensaje adecuado
        write('No se han procesado frases para calcular la media.'), nl
    ).