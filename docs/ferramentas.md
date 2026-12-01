# Guia das ferramentas

## Qual ferramenta usar?

| Preciso… | Use |
|---|---|
| Desenhar telas de site/app, protótipo clicável, componentes | **Penpot** |
| Organizar ideias, fluxo de usuário, mapa do site, rascunho rápido | **Excalidraw** |
| Criar logo, ícone, ilustração vetorial, arquivo para gráfica (SVG/PDF) | **Inkscape** |
| Tratar foto, recortar fundo, montagem | **GIMP** |
| Ilustração à mão livre, pintura digital (com mesa digitalizadora) | **Krita** |
| Mockup 3D de embalagem/produto, animação | **Blender** |
| Juntar/comprimir PDF de apresentação, converter imagem em PDF | **Stirling PDF** |
| Converter HEX ↔ RGB ↔ HSL, gerar QR code, lorem ipsum | **IT-Tools** |

## Penpot

### Primeiro acesso
1. Abra o Penpot pelo portal e clique em **Criar conta**.
2. Os e-mails de confirmação e convite caem no **Mailpit** (atalho no portal) até você configurar um SMTP real.
3. Crie uma **Equipe** (Team) e convide os colegas por e-mail.

### Vindo do Figma
- O Penpot abre arquivos `.penpot`. Para trazer do Figma, use o plugin oficial de exportação
  ou exporte os elementos como **SVG** e cole no Penpot (camadas e vetores são preservados).
- Componentes, variantes, auto layout (*Flex* e *Grid Layout*) e *Design Tokens* funcionam
  de forma parecida com o Figma.
- Atalhos de teclado são quase todos iguais.

### Biblioteca compartilhada
Crie um arquivo "Biblioteca da Marca" com cores, tipografia e componentes e publique como
**Biblioteca compartilhada**. Todos os arquivos do time podem usá-la e recebem as atualizações.

### Integração com IA
O serviço `penpot-mcp` permite que assistentes de IA compatíveis com MCP (como o Claude)
leiam e editem arquivos do Penpot. Veja a documentação oficial em https://help.penpot.app.

## Apps desktop no navegador

- Abra pelo portal (ou `https://HOST:PORTA`) e aceite o aviso de certificado.
- Salve os trabalhos em **/arquivos** — essa pasta é a mesma `compartilhado/arquivos`
  no computador que hospeda o ambiente e é vista por todos os apps.
- Para arrastar arquivos do seu computador para dentro do app, use o painel lateral
  do navegador (ícone de seta à esquerda da tela) → *Files*.
- Fontes colocadas em `compartilhado/fontes` aparecem nos apps depois de reiniciá-los:
  `docker compose restart inkscape gimp krita`.

## Excalidraw

- Os desenhos ficam salvos no navegador de cada pessoa. Para guardar, use
  **Menu → Salvar em…** (gera um `.excalidraw`) e coloque na pasta do projeto.
- Exporte para PNG/SVG para colar no Penpot.
