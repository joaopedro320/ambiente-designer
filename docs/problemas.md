# Requisitos e solução de problemas

## Requisitos de máquina

| Uso | Memória RAM | CPU | Disco |
|---|---|---|---|
| Só o núcleo (Portal, Penpot, Excalidraw, PDF, IT-Tools) | 4 GB | 2 núcleos | 10 GB |
| Núcleo + perfil `desktop` | 8 GB | 4 núcleos | 20 GB |
| Tudo (`completo`) | 12–16 GB | 4+ núcleos | 30 GB |

Funciona em Linux, Windows (Docker Desktop/WSL2) e macOS, em processadores Intel/AMD e ARM (Apple Silicon).

## Problemas comuns

**"PENPOT_SECRET_KEY ... Rode ./scripts/setup.sh"**
Falta o arquivo `.env`. Rode `./scripts/setup.sh`.

**"port is already allocated"**
Outra coisa usa a porta. Troque a porta correspondente no `.env` (ex.: `PORTA_PORTAL=8090`).

**Penpot abre mas não deixa logar / fica em loop**
O `PENPOT_PUBLIC_URI` no `.env` precisa ser exatamente o endereço do navegador
(ex.: `http://192.168.0.50:9001`). Corrija e rode `docker compose up -d`.

**Penpot ou um app desktop não abre (fica reiniciando)**
Veja `docker compose logs penpot-frontend` (ou `inkscape`, `gimp`…). Se aparecer
`Address family not supported by protocol`, a máquina não tem IPv6: coloque
`SEM_IPV6=true` no `.env` e rode `docker compose up -d` (com `--profile` se for app desktop).

**Os links do portal apontam para "localhost" nos computadores dos colegas**
Ajuste `HOST_PUBLICO` no `.env` para o IP/domínio da máquina e rode `docker compose up -d`.

**App desktop com tela preta ou sem áudio**
Use **https** (porta 31xx) — o navegador exige conexão segura para o vídeo funcionar.

**Não chega e-mail de convite**
Sem SMTP configurado, todos os e-mails vão para o Mailpit (http://HOST:8025).

**Windows: `./scripts/setup.sh` não roda**
Rode pelo terminal do *Git Bash* ou do *WSL*. Alternativa manual: copie `.env.example`
para `.env` e preencha `PENPOT_SECRET_KEY`, `PENPOT_DB_PASSWORD` e `DESKTOP_PASSWORD`
com textos longos e aleatórios.

## Ver logs

```bash
docker compose logs -f penpot-backend
docker compose logs -f inkscape
```
