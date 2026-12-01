# 🎨 Ambiente Designer

Um ambiente de design **100% open source** para o time, que sobe com um único comando.
Roda em qualquer máquina com Docker (um computador do escritório, um servidor ou uma VPS)
e todo mundo acessa pelo navegador.

![Portal do Ambiente Designer](docs/portal.png)

| Ferramenta | Para que serve | Endereço padrão |
|---|---|---|
| **Portal** | Página inicial com atalhos para tudo | http://localhost:8080 |
| **[Penpot](https://penpot.app)** | Interfaces, protótipos, componentes, design system (alternativa ao Figma) | http://localhost:9001 |
| **[Excalidraw](https://excalidraw.com)** | Quadro branco para rascunhos, fluxos e brainstorm | http://localhost:3030 |
| **[Stirling PDF](https://stirlingpdf.com)** | Juntar, comprimir, converter e assinar PDFs | http://localhost:8082 |
| **[IT-Tools](https://it-tools.tech)** | Conversor de cores, QR code, base64, lorem ipsum… | http://localhost:8081 |
| **Mailpit** | Caixa de e-mail de teste para convites do Penpot | http://localhost:8025 |
| **[Inkscape](https://inkscape.org)** ¹ | Vetores, logos, ilustração | https://localhost:3101 |
| **[GIMP](https://gimp.org)** ¹ | Tratamento e edição de fotos | https://localhost:3102 |
| **[Krita](https://krita.org)** ¹ | Pintura digital e ilustração | https://localhost:3103 |
| **[Blender](https://blender.org)** ² | 3D, mockups de produto, animação | https://localhost:3104 |

¹ perfil `desktop` · ² perfil `3d` — são os apps de computador rodando dentro do navegador.
Use **https** e aceite o aviso de certificado na primeira vez.

![Inkscape rodando no navegador](docs/inkscape.png)

---

## 🚀 Começando

**Pré-requisito:** [Docker](https://docs.docker.com/get-docker/) com o Docker Compose
(no Windows e no Mac, instale o Docker Desktop).

```bash
git clone <url-deste-repositorio> ambiente-designer
cd ambiente-designer
./scripts/setup.sh          # gera o .env com senhas aleatórias
docker compose up -d        # sobe o núcleo
```

Abra **http://localhost:8080** e pronto.

### Para o time inteiro acessar pela rede

Rode o setup informando o IP da máquina que vai hospedar (ex.: `192.168.0.50`):

```bash
./scripts/setup.sh 192.168.0.50
```

Os colegas acessam `http://192.168.0.50:8080`. Se já tinha um `.env`, edite
`HOST_PUBLICO` e `PENPOT_PUBLIC_URI` nele e rode `docker compose up -d` de novo.

### Ligando os apps desktop

```bash
docker compose --profile desktop up -d    # Inkscape, GIMP e Krita
docker compose --profile 3d up -d         # Blender
docker compose --profile completo up -d   # tudo de uma vez
```

Login: usuário `designer` e a senha que o `setup.sh` mostrou (fica em `DESKTOP_PASSWORD` no `.env`).

> 💡 Os apps desktop usam bastante memória (~1 GB cada). Ligue só os que o time usa.

---

## 📁 Pastas importantes

```
compartilhado/
├── arquivos/   → aparece como /arquivos dentro do Inkscape, GIMP, Krita e Blender
└── fontes/     → coloque .ttf/.otf aqui e elas ficam disponíveis nos apps desktop
dados/          → configurações e preferências de cada app desktop
backups/        → criada pelo script de backup
```

No Penpot, as fontes da marca são enviadas pela própria interface:
**Painel → Fontes → Enviar fonte**, e ficam disponíveis para todo o time.

---

## 🧰 Comandos do dia a dia

Se você tiver `make` instalado, há atalhos (veja `make ajuda`). Sem `make`:

| O que fazer | Comando |
|---|---|
| Subir | `docker compose up -d` |
| Parar | `docker compose --profile completo down` |
| Ver o que está rodando | `docker compose ps` |
| Ver logs do Penpot | `docker compose logs -f penpot-backend` |
| Atualizar tudo | `docker compose --profile completo pull && docker compose up -d` |
| Backup | `./scripts/backup.sh` |
| Restaurar backup | `./scripts/restaurar.sh backups/AAAA-MM-DD_HHMM` |

> ⚠️ **Antes de atualizar o Penpot de versão**, faça um backup.

---

## 🔒 Segurança

- Por padrão o ambiente é pensado para **rede interna** (escritório / VPN).
- Depois que todo mundo criar conta no Penpot, feche o cadastro: no `.env`, troque
  `enable-registration` por `disable-registration` em `PENPOT_FLAGS` e rode `docker compose up -d`.
- Os apps desktop dão acesso a um terminal dentro do contêiner — **não exponha essas portas
  na internet** sem um proxy reverso com autenticação.
- Para publicar na internet, veja [docs/publicar-na-internet.md](docs/publicar-na-internet.md).

---

## 📚 Mais documentação

- [Guia das ferramentas e fluxos de trabalho](docs/ferramentas.md) — qual ferramenta usar para quê, como migrar do Figma
- [Requisitos e solução de problemas](docs/problemas.md)
- [Publicar na internet com HTTPS](docs/publicar-na-internet.md)
- [Como contribuir](CONTRIBUTING.md)

## 📄 Licença

Os arquivos deste repositório estão sob a licença [MIT](LICENSE).
Cada ferramenta incluída mantém a sua própria licença open source
(Penpot: MPL-2.0 · Excalidraw: MIT · Stirling PDF: MIT · IT-Tools: GPL-3.0 ·
Homepage: GPL-3.0 · Inkscape, GIMP, Krita, Blender: GPL).
