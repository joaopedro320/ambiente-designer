# Publicar na internet com HTTPS

Para acessar fora do escritório, a forma mais simples e segura é colocar um proxy reverso
com HTTPS automático na frente. Exemplo com [Caddy](https://caddyserver.com) (open source).

## 1. DNS
Crie registros apontando para o IP do servidor, por exemplo:

- `design.suaempresa.com` → portal
- `penpot.suaempresa.com` → Penpot
- `quadro.suaempresa.com` → Excalidraw
- `pdf.suaempresa.com` → Stirling PDF

## 2. Ajuste o `.env`

```env
HOST_PUBLICO=design.suaempresa.com
PENPOT_PUBLIC_URI=https://penpot.suaempresa.com
# remova "disable-secure-session-cookies" e feche o cadastro:
PENPOT_FLAGS=disable-email-verification enable-smtp enable-login-with-password disable-registration enable-prepl-server enable-mcp
```

Configure também um SMTP real (`SMTP_HOST`, `SMTP_USER`…) para os convites chegarem.

> Os atalhos do portal usam `http://HOST:PORTA`. Atrás de um proxy com subdomínios,
> edite `config/homepage/services.yaml` e troque os `href` pelos endereços finais.

## 3. Caddyfile

```caddyfile
design.suaempresa.com {
    basic_auth {
        # gere o hash com: docker run --rm caddy caddy hash-password
        equipe $2a$14$TROQUE_PELO_HASH
    }
    reverse_proxy localhost:8080
}
penpot.suaempresa.com {
    reverse_proxy localhost:9001
}
quadro.suaempresa.com {
    reverse_proxy localhost:3030
}
pdf.suaempresa.com {
    basic_auth {
        equipe $2a$14$TROQUE_PELO_HASH
    }
    reverse_proxy localhost:8082
}
```

## 4. Firewall
Libere apenas as portas **80** e **443**. Mantenha as portas 8080, 9001, 31xx etc.
fechadas para a internet.

> ⚠️ Os apps desktop (Inkscape, GIMP, Krita, Blender) dão acesso a um terminal com `sudo`
> dentro do contêiner. Só publique esses apps atrás de autenticação forte (ou de uma VPN
> como [WireGuard](https://www.wireguard.com) / [Tailscale](https://tailscale.com) / [Headscale](https://headscale.net)).
