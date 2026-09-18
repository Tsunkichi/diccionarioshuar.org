# diccionarioshuar.org

Sitio placeholder en construcción para [diccionarioshuar.org](https://diccionarioshuar.org).

## Stack

HTML + CSS estático puro. Sin dependencias de build. Servido con `nginx:alpine`.

## Despliegue

Despliegue continuo via Coolify + GitHub. Cada push a `main` desencadena un redeploy automático.

## Estructura

```
.
├── index.html       ← el sitio completo (con redes, sección Acerca de y Línea de Tiempo interactiva)
├── imágenes/        ← carpetas de fotografías organizadas por fechas y eventos
├── Dockerfile       ← nginx:alpine
├── nginx.conf       ← config de producción (headers, gzip, health check, caché de medios)
└── .dockerignore
```

## Agregar nuevos eventos a la Línea de Tiempo

1. Crea una carpeta dentro de `imágenes/` con la fecha y nombre del evento, y coloca dentro las fotos (ej. `.jpg`, `.png`, `.webp`).
2. En `index.html`, añade un nuevo objeto al arreglo `TIMELINE_EVENTS` en la etiqueta `<script>` con la fecha, título, descripción, ruta de la carpeta y los nombres de las fotos.
3. Haz `git add . && git commit -m "nuevo evento en la línea de tiempo" && git push` para el despliegue automático.
