# detect dashboard — Render free

Este repositório contém o Dockerfile, o blueprint do Render e o pacote
`deploy.zip` com o painel + scanner.

No Render, importe como Blueprint e preencha:

- DETECT_ADMIN_USER
- DETECT_ADMIN_PASSWORD

Plano free: dados locais (contas de equipe, PINs, links, strings e relatórios)
são perdidos em restart/redeploy. O admin é recriado pelas variáveis.
