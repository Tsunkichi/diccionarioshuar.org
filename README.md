# diccionarioshuar.org

Sitio placeholder en construcción para [diccionarioshuar.org](https://diccionarioshuar.org).

## Stack

HTML + CSS estático puro. Sin dependencias de build. Servido con `nginx:alpine`.

## Despliegue

Despliegue continuo via Coolify + GitHub. Cada push a `main` desencadena un redeploy automático.

## Estructura

```
.
├── index.html       ← el sitio completo
├── Dockerfile       ← nginx:alpine
├── nginx.conf       ← config de producción (headers, gzip, health check)
└── .dockerignore
```

## Actualizar el sitio

1. Edita `index.html`
2. `git add index.html && git commit -m "update" && git push`
3. Coolify detecta el push y redespliega automáticamente
