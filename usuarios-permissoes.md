# Usuários e permissões — especificação inicial

## Status
Especificação para aprovação e desenvolvimento; não há login, gestão de usuários, banco de dados ou controle de acesso implementados nos protótipos. O CRM e o ERP são de uso interno da Seed Tech X. Os papéis abaixo são propostos e devem ser aprovados antes de implementação. Login e autorização precisam funcionar independentemente da aparência do menu.

## Perfis iniciais propostos
- **Admin:** acesso administrativo aos módulos habilitados; pode criar, consultar, alterar, inativar, reativar e excluir usuários; gerencia atribuição de perfis e permissões.
- **Comercial:** acesso às funções comerciais do CRM necessárias ao trabalho; sem acesso automático à gestão de usuários nem ao financeiro sensível.
- **Financeiro:** acesso às funções financeiras do ERP necessárias ao trabalho; sem gestão de usuários e sem acesso automático a todos os dados comerciais.
- **Desenvolvedor:** suporte técnico e desenvolvimento com privilégios mínimos. Ter acesso técnico não concede automaticamente acesso ao financeiro, aos contatos reais, ao conteúdo de clientes, nem à gestão de usuários. Acesso produtivo excepcional deve ser aprovado e auditado.

Estes limites são ponto de partida, não decisão definitiva. Validar consultas, criação, edição, exportação e exclusão por módulo e por perfil. Uma pessoa pode ter mais de um perfil: confirmado por Mauro. O Admin atribui os perfis, e o servidor aplica a união das permissões aprovadas, sem privilégios adicionais implícitos. Não permitir que outro perfil promova a si mesmo.

## Cadastro e manutenção
1. Admin informa nome, e-mail individual, estado e perfil(is); servidor valida e-mail, unicidade e permissões. Não compartilhar contas entre pessoas.
2. Criar acesso apenas por mecanismo de convite ou definição segura de senha oferecido por provedor/biblioteca de identidade consolidada. Não enviar senha por WhatsApp nem fixar senhas padrão em código ou repositório.
3. Admin pode editar nome, e-mail e papéis; validar regras e registrar quem alterou, quando e o que mudou sem expor credenciais.
4. Admin pode **inativar** o usuário, revogando sessões e credenciais; a pessoa perde acesso imediatamente, sem apagar seus registros históricos. Pode ser reativado mediante ação de Admin.
5. Admin pode **excluir** um usuário mediante confirmação explícita, depois de checar responsabilidades e impactos; revogar sessões e acessos. Planejar transferência de tarefas e registros. Reter histórico necessário por meio de identificador ou referência histórica apropriada, conforme política de retenção e orientação jurídica; não apagar clientes, oportunidades ou lançamentos em cascata. Definir dados pessoais a reter, anonimizar e apagar conforme LGPD e obrigações legais. O fluxo de exclusão definitiva não deve fingir que exclusão de acesso equivale a apagar todos os dados pessoais.
6. Impedir a inativação, exclusão ou remoção de permissão do **último Admin ativo**. Impedir autoexclusão e auto-inativação, a menos que um fluxo seguro seja posteriormente aprovado. Garantir estas regras no servidor e em operação transacional para evitar condições de corrida.
7. O próprio usuário pode editar dados pessoais somente se essa permissão for expressamente definida; ninguém pode alterar o próprio papel ou ampliar seus próprios privilégios.
8. Qualquer mudança sensível requer autorização no servidor e registro de auditoria, com tratamento de erro e acesso negado por padrão. Logs não devem conter senhas, tokens ou dados pessoais desnecessários.

## Independência dos módulos
Site, CRM e ERP têm containers separados. Contas e permissões são um recurso futuro compartilhado entre CRM e ERP, possivelmente em serviço de identidade separado; isso cria uma dependência explícita. Parar CRM ou ERP não apaga usuários. Desligar a identidade pode impedir login dos dois: documentar comportamento, riscos e recuperação. Controlar módulo por perfil deve ser aplicado no backend, não apenas ocultando menus ou desligando containers.

## Critérios mínimos de aceite
- Admin cria, edita, inativa, reativa e exclui usuários; outra função não consegue executar a gestão mesmo usando chamada direta à API.
- E-mail único; testes para entrada inválida, conta inativa, alteração de perfil, sessão revogada e identificação do usuário responsável. Testar a união das permissões aprovadas para usuários com múltiplos perfis, incluindo mudança de perfil e ausência de privilégios extras.
- Não é possível bloquear/remover o último Admin ativo, inclusive em operações simultâneas; não há senha padrão ou credenciais no repositório.
- Excluir usuário não exclui clientes, tarefas ou lançamentos em cascata; revisão de vínculos, histórico e política de retenção.
- Registrar alterações de usuários em auditoria sem segredos; testar navegação por teclado e responsividade.
- Testar backup e restauração, autorização por função, acessos diretos não autorizados e funcionamento dos módulos com outro container parado. Não usar dados reais até revisão e aprovação.
