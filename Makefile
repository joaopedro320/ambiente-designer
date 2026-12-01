# Atalhos opcionais. Rode `make ajuda` para ver a lista.
.PHONY: ajuda setup subir desktop 3d completo parar status logs atualizar backup

ajuda:
	@echo "make setup      - gera o .env com senhas aleatórias"
	@echo "make subir      - sobe o núcleo (portal, Penpot, Excalidraw, PDF, IT-Tools)"
	@echo "make desktop    - + Inkscape, GIMP e Krita no navegador"
	@echo "make 3d         - + Blender no navegador"
	@echo "make completo   - sobe tudo"
	@echo "make parar      - para tudo"
	@echo "make status     - mostra o que está rodando"
	@echo "make logs       - acompanha os logs"
	@echo "make atualizar  - baixa versões novas e reinicia"
	@echo "make backup     - backup do Penpot e das pastas"

setup:     ; ./scripts/setup.sh
subir:     ; docker compose up -d
desktop:   ; docker compose --profile desktop up -d
3d:        ; docker compose --profile 3d up -d
completo:  ; docker compose --profile completo up -d
parar:     ; docker compose --profile completo down
status:    ; docker compose --profile completo ps
logs:      ; docker compose logs -f --tail=100
atualizar: ; docker compose --profile completo pull && docker compose up -d
backup:    ; ./scripts/backup.sh
