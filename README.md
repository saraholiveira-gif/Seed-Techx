# Seed Tech X — base modular

Base inicial para evoluir com Claude e GitHub. Contém um site estático e dois **protótipos visuais** de CRM e ERP. O CRM e o ERP não cadastram dados, não possuem login, API, banco de dados ou funcionalidades de produção. Não carregue informações reais nem exponha esses protótipos na internet. O site comunica os serviços e abre o WhatsApp, mas deve ser revisado antes de publicar.

**Uso confirmado:** CRM e ERP serão internos à Seed Tech X. Os clientes externos são atendidos e cadastrados pela equipe; não terão acesso aos sistemas nesta fase. Perfis informados: Admin, Comercial, Financeiro e Desenvolvedor. Um usuário pode acumular perfis, com as permissões autorizadas de cada um. A gestão de usuários (incluir, alterar, inativar e excluir) está especificada em `docs/usuarios-permissoes.md`, mas ainda não foi implementada.

## Estrutura

```
apps/site/            Site institucional
apps/crm/             Protótipo visual do CRM
apps/erp/             Protótipo visual do ERP
shared/               Identidade visual e arquivos fornecidos
Dockerfile            Imagem estática comum, gerada por módulo
compose.yaml          Três serviços, cada um com seu próprio profile
CLAUDE.md             Orientações para o Claude Code
prompts-claude.md     Prompts em etapas para implementar sistemas reais
docs/                 Arquitetura, regras e identidade visual
```

## Rodar com Docker Compose

Requisitos: Docker Desktop ou Docker Engine com plugin Compose. Execute na pasta que contém `compose.yaml`. No primeiro build, a imagem nginx precisa ser obtida do registro.

```bash
# Cada comando liga somente o módulo escolhido:
docker compose --profile site up -d --build
# http://localhost:8080

docker compose --profile crm up -d --build
# http://localhost:8081

docker compose --profile erp up -d --build
# http://localhost:8082

# Parar e religar apenas o CRM (mesma lógica para site e erp):
docker compose --profile crm stop crm
docker compose --profile crm start crm

# Visualizar serviços e validar configuração:
docker compose --profile site --profile crm --profile erp ps
docker compose --profile site --profile crm --profile erp config
```

Para ligar os três de uma vez: `docker compose --profile site --profile crm --profile erp up -d --build`. As portas foram vinculadas a `127.0.0.1`, acessíveis apenas na própria máquina. `stop` não apaga containers ou volumes. Não use `down -v` sem uma estratégia de backup e revisão: essa opção remove volumes nomeados do projeto quando existirem. Nesta versão ainda não existem volumes nem dados persistentes. Ligar/desligar containers é uma decisão de infraestrutura, **não** uma permissão por usuário ou cliente.

### Conferir a interface sem Docker

Copie a pasta `shared` para `assets` dentro do módulo a visualizar, e abra seu `index.html`. Isso é apenas para visualização local; a imagem Docker já copia esses arquivos automaticamente. Exemplo: `cp -R shared apps/site/assets` e abra `apps/site/index.html`. Remova a cópia antes de enviar ao GitHub se quiser evitar duplicação: `rm -rf apps/site/assets`.

## Enviar ao GitHub

1. Crie um **repositório privado vazio** no GitHub, sem README, licença ou gitignore iniciais, e copie o endereço HTTPS ou SSH fornecido pelo GitHub.
2. No terminal, dentro desta pasta (com Git configurado):

```bash
git init
git add .
git status  # revise arquivos, imagens e confirme ausência de segredos
git commit -m "Base modular inicial Seed Tech X"
git branch -M main
git remote add origin URL_DO_REPOSITORIO
git push -u origin main
```

Substitua `URL_DO_REPOSITORIO` pelo endereço real. Não inclua senhas, tokens, informações de clientes, backups ou chaves. A autenticação do GitHub será feita no seu próprio ambiente. Nenhum repositório foi criado ou publicado automaticamente.

## Próxima etapa com Claude

Abra o repositório no Claude Code; leia `CLAUDE.md` e execute os prompts de `prompts-claude.md` **um por vez**, com revisão humana e testes. A stack de backend, autenticação, permissões internas e implantação ainda precisa ser aprovada. Não confundir layout com produto pronto. Veja `docs/arquitetura.md` e `docs/regras.md`.
