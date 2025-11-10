% rules.pl
% Regras do sistema especialista Mercado de Carbono
% Produz a meta/1: resultado(classificacao(Risco), recomendacao(Rec), creditos_sugeridos(Cred), grupo(Grps), prazo_dias(Prazo))

:- discontiguous meta/1.      % permite cláusulas meta/1 separadas
:- dynamic obs/1.
:- dynamic fired/1.
:- dynamic resultado_intermediario/1.

%% ===== meta principal =====
meta(
    resultado(
        classificacao(Risco),
        recomendacao(Rec),
        creditos_sugeridos(Cred),
        grupo(Grps),
        prazo_dias(Prazo)
    )
) :-
    retractall(fired(_)),              % limpa trilha anterior
    retractall(resultado_intermediario(_)),
    calcular_net_emissao(Net),
    tamanho_emissor(Net, Tam),
    regra_risco(Net, Risco),
    regra_recomendacao(Net, Risco, Rec),
    calcular_creditos_sugeridos(Net, Cred),
    regra_grupo(Risco, Grps),
    regra_prazo(Risco, Prazo),

    % registrar fatos intermediarios para explain.pl
    assertz(resultado_intermediario([net(Net),tamanho(Tam)])),
    assertz(fired(meta_final)).        % marca que meta foi construída

%% fallback se setor não informado
meta(resultado(classificacao(sem_dados), recomendacao(sem_dados), creditos_sugeridos(0), grupo([]), prazo_dias(0))) :-
    \+ setor(_),
    assertz(fired(falta_setor)), !.

%% ===== Derivações e regras auxiliares =====

% pegar setor informado
setor(S) :- obs(setor(S)).

% calcular emissao líquida = emissao_reportada - compensacoes_anteriores
calcular_net_emissao(Net) :-
    ( obs(emissao(T)) -> true ; T = 0 ),
    ( obs(compensacoes_anteriores(C)) -> true ; C = 0 ),
    Net0 is T - C,
    ( Net0 < 0 -> Net = 0 ; Net = Net0 ),   % não considerar negativo
    assertz(fired(calcular_net_emissao(Net))).

% tamanho do emissor baseado na emissão líquida
tamanho_emissor(Net, pequeno) :-
    Net < 100,
    assertz(fired(tamanho_pequeno)).
tamanho_emissor(Net, medio) :-
    Net >= 100,
    Net < 1000,
    assertz(fired(tamanho_medio)).
tamanho_emissor(Net, grande) :-
    Net >= 1000,
    assertz(fired(tamanho_grande)).

% regra risco: compara net_emissao com quota por setor
regra_risco(Net, alto) :-
    setor(S), allowed_quota(S, Quota),
    Net > Quota,
    assertz(fired(risco_alto(S,Net,Quota))).
regra_risco(Net, medio) :-
    setor(S), allowed_quota(S, Quota),
    Net =< Quota,
    Net >= (0.8 * Quota),
    assertz(fired(risco_medio(S,Net,Quota))).
regra_risco(Net, baixo) :-
    setor(S), allowed_quota(S, Quota),
    Net < (0.8 * Quota),
    assertz(fired(risco_baixo(S,Net,Quota))).

% regra recomendacao: combina risco e existencia de planos de reducao
regra_recomendacao(_Net, alto, recomendacao([reduzir_emissao, comprar_creditos, revisar_estrategia])) :-
    assertz(fired(rec_reduzir_comprar)).
regra_recomendacao(_Net, medio, recomendacao([comprar_creditos, incentivar_compensacao, monitorar])) :-
    assertz(fired(rec_comprar_monitorar)).
regra_recomendacao(_Net, baixo, recomendacao([monitorar, considerar_compensacao_voluntaria])) :-
    assertz(fired(rec_monitorar)).

% calcula créditos sugeridos (se Net > quota, sugere diferença)
calcular_creditos_sugeridos(Net, Cred) :-
    setor(S),
    allowed_quota(S, Quota),
    ( Net > Quota -> Diff is Net - Quota, Cred is round(Diff) ; Cred = 0 ),
    assertz(fired(creditos_sugeridos(Cred))).

% grupo responsável
regra_grupo(Risco, Grps) :-
    grupo_responsavel(Risco, Grps),
    assertz(fired(grupo_definido(Risco,Grps))).

% prazo sugerido (dias)
regra_prazo(Risco, Prazo) :-
    prazo_fator(Risco, Prazo),
    assertz(fired(prazo(Prazo))).
