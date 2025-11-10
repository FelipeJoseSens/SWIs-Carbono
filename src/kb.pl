% kb.pl
% Base de conhecimento: domínios, quotas e mapeamentos (valores fictícios)

:- dynamic allowed_quota/2.
:- dynamic setor_nome/2.

% Quota permitida (toneladas CO2e) por setor (exemplo)
allowed_quota(industria, 1000).
allowed_quota(energia,   5000).
allowed_quota(transporte,2000).
allowed_quota(agricultura,1500).
allowed_quota(residencial,100).

% Nomes legíveis de setores
setor_nome(industria, 'Indústria').
setor_nome(energia,   'Setor de Energia').
setor_nome(transporte,'Transporte').
setor_nome(agricultura,'Agricultura').
setor_nome(residencial,'Residencial').

% Grupos responsáveis (para encaminhamento)
grupo_responsavel(alto,    [sustainability_team, finance]).
grupo_responsavel(medio,   [sustainability_team]).
grupo_responsavel(baixo,   [compliance_team]).

% Fator de prioridade fictício para prazos (em dias)
prazo_fator(alto, 7).    % atuar em até 7 dias
prazo_fator(medio, 30).  % atuar em até 30 dias
prazo_fator(baixo, 90).  % acompanhar / relatório trimestral
