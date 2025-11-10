% ui.pl
% Interface de perguntas via console. Usa obs/1 para gravar observações.
:- dynamic obs/1.

pergunta_yesno(Campo, Texto) :-
    format("~w (s/n): ", [Texto]),
    read(Ans0),
    downcase_atom(Ans0, Ans),
    ( Ans == s -> Term =.. [Campo, sim], assertz(obs(Term))
    ; Ans == n -> Term =.. [Campo, nao], assertz(obs(Term))
    ; format("Entrada invalida. Digite s ou n.~n"),
      pergunta_yesno(Campo, Texto) ).

coletar_observacoes :-
    format("Setor (industria/energia/transporte/agricultura/residencial): "),
    read(S),
    assertz(obs(setor(S))),

    format("Emissao reportada (toneladas CO2e, numero): "),
    read(T),
    ( number(T) -> assertz(obs(emissao(T))) ; assertz(obs(emissao(0))) ),

    format("Compensacoes anteriores (toneladas CO2e, numero): "),
    read(C),
    ( number(C) -> assertz(obs(compensacoes_anteriores(C))) ; assertz(obs(compensacoes_anteriores(0))) ),

    pergunta_yesno(tem_plano_reducao, "Possui plano de reducao implementado?"),
    pergunta_yesno(projecto_compensacao, "Existe projeto de compensacao ativo (ex.: reflorestamento)?").

% cleanup: remover observacoes e trilha de regras
cleanup :-
    retractall(obs(_)),
    retractall(fired(_)),
    retractall(resultado_intermediario(_)).
