% main.pl
% Ponto de entrada do sistema especialista Mercado de Carbono

:- ["kb.pl","rules.pl","ui.pl","explain.pl"].

start :-
    banner,
    menu.

banner :-
    format("~n=== Sistema Especialista: Mercado de Carbono ===~n"),
    format("Desenvolvido por: <Seu Nome Aqui> (@seuGitHub)~n~n").

menu :-
    format("1) Executar avaliação de emissões~n2) Sair~n> "),
    read(Opt),
    ( Opt = 1 -> run_case, cleanup, menu
    ; Opt = 2 -> format("Saindo...~n")
    ; format("Opcao invalida.~n"), menu ).

run_case :-
    coletar_observacoes,
    ( meta(Result) ->
        explicar(Result),
        format("~nRESULTADO: ~w~n", [Result])
    ; format("~nNao foi possivel concluir a avaliacao. Revise as respostas.~n")
    ),
    true.    % garante sucesso do predicado
