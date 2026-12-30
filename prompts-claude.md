# Roteiro de prompts para Claude

Abra a pasta raiz deste repositório no Claude Code. Execute **um prompt por vez**; revise plano, código e testes antes do próximo. Adapte as decisões em aberto com a equipe. Esses prompts são instruções para trabalho futuro, não software já implementado.

## 0 — Diagnóstico e desenho
> Leia README.md, CLAUDE.md e docs/. Faça inventário e explique o que funciona e o que é apenas protótipo. Proponha plano incremental para site, CRM e ERP em containers independentes, com dependências explícitas e comandos de operação. Considere confirmado que CRM e ERP são de uso interno da Seed Tech X. Clientes externos são registros, não usuários. Faça perguntas essenciais sobre equipe, permissões internas, tecnologia e hospedagem; não implemente multiempresa sem aprovação. Não implemente nem instale nada antes de apresentar o plano.

## 1 — Consolidar site
> Após eu aprovar o plano, melhore somente o site institucional existente: responsividade, acessibilidade e SEO básico, mantendo a identidade e o WhatsApp. Não crie depoimentos, números ou clientes fictícios. Valide links e telas desktop e mobile, preserve sua execução isolada no Compose e mostre testes e pendências. Não publique.

## 2 — Base segura para dados
> Após confirmar arquitetura e perfis internos, implemente a fundação mínima de autenticação e autorização usando biblioteca/provedor consolidado, persistência e migrações. Se houver múltiplas empresas, implemente isolamento de dados em todas as operações e testes de acesso cruzado; não confie em organization_id do cliente. Documente backups, recuperação, secrets e dependências. Sem usuários padrão, dados reais, deploy ou credenciais no repositório. Inclua testes positivos e negativos e instruções reproduzíveis.

## 2B — Gestão de usuários
> Após aprovar a base de identidade, implemente a gestão de usuários descrita em docs/usuarios-permissoes.md. Perfis: Admin, Comercial, Financeiro e Desenvolvedor; um usuário pode ter vários perfis, acumulando apenas as permissões aprovadas. Teste a união das permissões no servidor e alterações de perfil; permita ao Admin incluir, alterar, inativar, reativar e excluir usuários com confirmação e checagem de vínculos, preservando dados operacionais e histórico conforme política aprovada. Proteja o último Admin ativo inclusive em operações simultâneas, negue acesso por padrão, invalide sessões após desativação/exclusão e não permita autoelevação. Use biblioteca/provedor de identidade consolidado. Implemente autenticação, autorização no servidor e auditoria sem segredos; testes para perfis, chamadas diretas não autorizadas, e-mail duplicado, sessão revogada e último Admin; documente execução e limitações. Não use dados reais ou publique.

## 3 — CRM real
> Após aprovar a base, implemente CRM mínimo: contatos, oportunidades, funil e atividades, respeitando docs/regras.md. Aplique validação e permissões no backend, isolamento por organização se aplicável e histórico de alterações. Não presuma o conjunto final de campos e estados: apresente dúvidas primeiro. Inclua testes de fluxo, acesso não autorizado e restauração. Mantenha o site e ERP executáveis com CRM desligado.

## 4 — ERP por módulo
> Após aprovar escopo, implemente cadastros e contas a pagar/receber gerenciais. Use valores exatos, estados explícitos, baixa confirmada e estorno rastreável; sem movimentar dinheiro, gerar nota fiscal ou prometer conformidade fiscal. Faça testes de permissões, cálculo, alterações e integridade. Preserve a independência dos containers e documente dependências.

## 5 — Integração entre módulos
> Desenhe e implemente somente depois de aprovar o contrato de dados: ação autorizada no CRM cria registro no ERP via API versionada; trate falhas, indisponibilidade, timeout, repetição e idempotência. Sem acesso direto às tabelas privadas. Demonstre com testes que o site continua acessível com CRM ou ERP parados e que nenhuma operação contorna autorização.

## 6 — Checklist de produção
> Faça auditoria do que está pronto e do que falta: HTTPS, autenticação, autorizações, isolamento, secrets, backup/restauração testado, monitoramento, atualizações, LGPD, acessibilidade, testes, deploy, rollback e licenças. Não publique. Diferencie riscos bloqueantes de melhorias posteriores.
