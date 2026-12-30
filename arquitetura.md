# Arquitetura proposta

## O que existe hoje
Três imagens estáticas nginx; três serviços Compose (`site`, `crm`, `erp`), independentes e ligados por profiles, cada um com sua própria porta local. Copiam o mesmo CSS/logomarca durante o build. Nenhum banco, API, autenticação, processamento de dados ou flags por cliente foi implementado. Reconstruir cada imagem após alterações em `shared/`. Remover/parar um container estático não altera os outros. As portas estão restritas a localhost; não são configuração de produção.

## Decisão confirmada
O CRM e o ERP deste projeto serão usados apenas internamente pela Seed Tech X. As empresas externas serão clientes cadastrados, não organizações usuárias do sistema. Não criar SaaS multiempresa, provisionamento de clientes ou permissões de acesso externas sem nova decisão. Mesmo no uso interno, aplicar autenticação, permissões por função, isolamento dos dados, auditoria e backups.

Perfis informados: Admin, Comercial, Financeiro e Desenvolvedor. Consultar `usuarios-permissoes.md` para regras de usuários propostas.

## Evolução proposta — ainda não implementada
- Site público com conteúdo e contato; formulário real somente após definição de política de privacidade, processamento, proteção contra abuso e armazenamento.
- CRM e ERP separados em aplicações/containers; APIs próprias ou API separada por contexto (decidir antes de implementar).
- Identidade compartilhada via provedor consolidado (p. ex., OIDC), sessões seguras e autorização feita no servidor. Se a identidade ficar indisponível, novos logins podem falhar: definir política explícita de disponibilidade.
- Persistência por módulo, com migrações, backup, teste de restauração e política de retenção. Um banco compartilhado simplifica o início, mas passa a ser dependência comum e não oferece isolamento por si só.
- Integração entre módulos por API versionada/eventos, com timeout, retries limitados, idempotência e tratamento de indisponibilidade. Evitar acoplamento direto às tabelas de outro módulo.
- Se houver múltiplos clientes, primeiro definir tenancy: organização, membros, papéis, limites de dados e operação quando o usuário pertence a várias organizações. `organization_id` não basta isoladamente: validar em cada consulta e operação, com testes negativos de acesso cruzado.
- Um catálogo de habilitações por cliente, mantido no servidor, é necessário para ativar funcionalidade comercialmente por organização. Ocultar menus ou desligar containers não equivale a controle de acesso; acesso deve ser negado no backend.
- Desativação por cliente: suspender novas operações, respeitar retenção e exportação contratuais, manter dados conforme política e registrar auditoria. Reativação não apaga os dados. Deletar apenas por fluxo autorizado e política apropriada.
- Produção requer HTTPS, proxy reverso configurado, rede privada, credenciais seguras, patches, logs/monitoramento sem dados sensíveis, limites de taxa, revisão de segurança e plano de recuperação.

## Decisões pendentes
1. Quais pessoas usarão o sistema e qual será o escopo de acesso de cada perfil?
2. Como organizar o acesso interno por função e proteger os dados dos clientes cadastrados?
3. Tecnologia de backend e banco, provedor de identidade, hospedagem e domínios.
4. Perfis e permissões; módulos prioritários; fluxos financeiros e integrações.
5. Responsável por backups, incidentes, LGPD, contratos e suporte.
