% explain.pl
% Explicação textual das regras que foram disparadas

:- dynamic fired/1.
:- dynamic resultado_intermediario/1.

explicar(
    resultado(classificacao(Risco), recomendacao(Rec), creditos_sugeridos(Cred), grupo(Grps), prazo_dias(Prazo))
) :-
    format("~n[Explicacao]~n"),
    ( obs(setor(S)) -> setor_nome(S, SN), format("- Setor: ~w (~w)~n", [S,SN]) ; format("- Setor: nao informado~n") ),
    ( resultado_intermediario(L) -> ( member(net(Net), L) -> true ; Net = desconhecido ), ( member(tamanho(Tam), L) -> true ; Tam = desconhecido ), format("- Emissao liquida (tCO2e): ~w (~w)~n", [Net,Tam]) ; format("- Emissao liquida: calculada dinamicamente~n") ),

    format("- Regras disparadas (trilha):~n"),
    ( findall(X, fired(X), Lst), Lst \= [] -> listar_fired(Lst) ; format("  (Nenhuma regra registrada)~n") ),

    format("~n- Classificacao de risco: ~w~n", [Risco]),
    format("- Recomendacao: ~w~n", [Rec]),
    format("- Creditos sugeridos (tCO2e): ~w~n", [Cred]),
    format("- Grupo(s) responsavel(eis): ~w~n", [Grps]),
    format("- Prazo sugerido (dias): ~w~n", [Prazo]).

listar_fired([]).
listar_fired([H|T]) :-
    format("  * ~w~n", [H]),
    listar_fired(T).
