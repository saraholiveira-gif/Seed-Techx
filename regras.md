# Regras e critérios propostos — aguardam validação

## Escopo confirmado
CRM e ERP são para uso interno da Seed Tech X. Clientes externos são registros comerciais, não usuários do sistema. A equipe deve definir os perfis e os dados que cada função pode consultar ou alterar. Multiempresa e acesso externo não fazem parte do MVP atual.

Perfis informados: Admin, Comercial, Financeiro e Desenvolvedor. Gestão de usuários e controles mínimos estão especificados em `usuarios-permissoes.md`, pendentes de implementação e validação.

## Base comum
- Cada registro deve ter identificador, organização (se houver clientes separados), criação/atualização, usuário responsável quando aplicável e estado. Não confiar em identificadores fornecidos pelo navegador sem validar sessão e autorização.
- Ações de criação, alteração e exclusão exigem autorização no servidor, validação e histórico de auditoria adequado, sem gravar segredos ou dados sensíveis desnecessários.
- Inativar um módulo não remove automaticamente dados, usuários ou histórico. Retenção, exportação, exclusão e reativação dependem de política aprovada e LGPD.
- Interface sem permissão deve ocultar o que não pode ser usado; backend deve negar chamadas não autorizadas mesmo que o usuário tente acessar diretamente.

## CRM — proposta MVP
- Contato: nome, empresa opcional, meio de contato, responsável e origem. Definir consentimento/finalidade e campos obrigatórios com a equipe.
- Oportunidade: contato/empresa, título, responsável, etapa, valor estimado opcional, próxima ação e motivo de perda quando aplicável.
- Funil inicial sugerido: novo contato → qualificação → proposta → ganho ou perdido. Permitir retorno de etapa apenas com registro de alteração. Não converter automaticamente proposta em venda sem ação autorizada.
- Atividades: título, responsável, prazo e estado; registrar mudança e exibir pendências. Duplicidade: avisar por e-mail/telefone normalizados dentro da organização, sem bloquear cegamente; definir regra final.

## ERP — proposta MVP
- Priorizar cadastros e contas a pagar/receber de caráter gerencial. Registrar empresa, descrição, vencimento, valor, estado, categoria e responsável. Separar previsto, pago/recebido e cancelado.
- Baixa exige confirmação, data e valor efetivamente pago/recebido. Estorno gera evento rastreável, sem apagar movimentação original. Permissões financeiras separadas das comerciais.
- Usar valor decimal exato ou inteiro em centavos, nunca float. Não efetuar pagamentos bancários, emitir documentos fiscais ou apresentar relatórios contábeis/fiscais como válidos sem escopo, integrações e validação profissional específicos.

## Integrações
- Exemplo proposto: formulário gera contato/oportunidade no CRM apenas após implementação de API autenticada e proteção contra spam, com consentimento/finalidade conforme aplicável. Uma falha no CRM não deve travar o site público.
- CRM → ERP: somente por ação autorizada e acordo de dados. Evitar duplicações com chave de idempotência, tratar indisponibilidade e registrar resultado.

## Critérios mínimos para liberar uma funcionalidade real
Autenticação e autorização testadas; validação de dados; isolamento entre clientes testado (se multiempresa); migrações e backup/restauração; logs e tratamento de erros; revisão de segurança; testes básicos e documentação. Aprovar com responsável antes de usar dados reais.
