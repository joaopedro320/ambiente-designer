# Como contribuir

Contribuições são bem-vindas! Algumas ideias:

- Sugerir ou adicionar uma nova ferramenta open source útil para designers
- Melhorar a documentação e os guias
- Relatar problemas de instalação em sistemas diferentes

## Adicionando uma ferramenta

1. A ferramenta precisa ser **open source** e ter uma imagem Docker mantida.
2. Adicione o serviço no `docker-compose.yml`. Se for pesada, coloque-a em um
   `profiles:` para que não suba por padrão.
3. Crie uma variável de porta no `.env.example` (`PORTA_<NOME>`) e passe-a ao
   portal como `HOMEPAGE_VAR_PORTA_<NOME>`.
4. Adicione o atalho em `config/homepage/services.yaml`.
5. Documente na tabela do `README.md` e em `docs/ferramentas.md`.
6. Valide com `docker compose --profile completo config -q`.

## Pull requests

- Uma mudança por PR, com uma descrição curta do motivo.
- Nunca inclua o arquivo `.env`, senhas ou fontes com licença restrita.
