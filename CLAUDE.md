# Instruções do projeto para Claude Code

Este repositório contém protótipos. CRM e ERP são para uso interno da Seed Tech X; clientes externos são registros, não usuários de um SaaS. Não construir multiempresa sem nova autorização. Leia README.md e docs/ antes de editar. Preserve a marca, site e separação dos serviços. Responda em português. Não declare funcionalidade inexistente como pronta. Não publique, crie infraestrutura externa, adicione segredos ou altere dados reais sem autorização expressa.

Os perfis informados são Admin, Comercial, Financeiro e Desenvolvedor. Uma pessoa pode ter vários perfis; o servidor aplica a união das permissões atribuídas, sem privilégios extras. Leia docs/usuarios-permissoes.md. Implementar gestão de usuários (incluir, alterar e excluir, além de inativar e reativar) somente ao executar o marco aprovado, com autorização no servidor, auditoria, proteção do último Admin e testes. Não confundir especificação com funcionalidade existente.

## Contrato de trabalho
1. Faça inventário do código existente, apresente plano e lista de arquivos antes de implementar; explicite hipóteses e dúvidas que afetam arquitetura.
2. Implemente um módulo ou marco por vez e altere apenas o necessário. Teste as alterações e detalhe comandos, resultados e o que não foi testado.
3. Conserve `site`, `crm`, `erp` como containers de aplicações independentes. Verifique que parar CRM não derruba site ou ERP. Identidade, banco ou API futuros podem ser compartilhados, mas documente dependências: ao desativá-los, os dependentes podem parar. Não afirme isolamento por cliente só porque existem containers.
4. Não armazene credenciais no Git. Crie `.env.example` somente com placeholders. Não habilite usuários padrão ou senhas conhecidas. Não use dados reais no desenvolvimento.
5. Funcionalidades com dados exigem autenticação e autorização no servidor, isolamento validado por organização/cliente quando aplicável, validação de entrada, logs sem segredos, migrações e backups testados. Defina os limites do MVP antes de ativar uma API.
6. Integrações devem ter escopo autorizado, segredos em ambiente seguro, timeout, tratamento de erro, idempotência quando apropriado, e testes de falhas. Não criar mecanismos próprios de autenticação criptográfica; usar bibliotecas consolidadas e padrões.
7. Evite integrar IA, cobranças, contabilidade, NF-e/NFS-e, movimentação financeira ou integrações externas sem aprovação específica. Valores monetários usam centavos inteiros ou decimal exato; não usar float.
8. Não inventar clientes, métricas, depoimentos ou certificações. A11y: HTML semântico, teclado, foco visível, contraste e responsividade.
9. Antes de mudanças destrutivas, migrations com perda de dados, exclusão de volumes, publicação, envio de mensagens, pagamentos ou Git push, peça aprovação explícita.
10. Atualize documentação, estado de implementação, instruções de inicialização e testes; diferencie demonstrativo, implementado e pendente.
