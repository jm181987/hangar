# Hangar Estética Automotriz

Sitio web estático del taller en Rivera, Uruguay.

## Deploy en Coolify

1. Projects → New Resource → Public Repository.
2. Repositorio: `https://github.com/jm181987/hangar.git`; rama: `main`.
3. Build Pack: Dockerfile; Base Directory: `/`; Dockerfile Location: `/Dockerfile`.
4. Ports Exposes: `80`; Ports Mappings: dejar vacío. No requiere variables de entorno ni volúmenes.
5. Configurar un dominio HTTPS en Coolify y su DNS apuntando al servidor (A, y AAAA solo si IPv6 funciona). Coolify gestiona TLS mediante su proxy. También se puede usar el dominio generado por Coolify.
6. Deploy. El contenedor incluye un HEALTHCHECK HTTP a `/healthz` en el puerto 80; si Coolify gestiona el chequeo, usar GET `/healthz`, puerto 80, código 200.
7. Para deploy automático, conectar una GitHub App o configurar el webhook de GitHub en Coolify, con secreto privado, evento push y Auto deploy activado.

## Prueba local

```sh
docker build -t hangar .
docker run --rm -p 8080:80 hangar
```

Abrir http://localhost:8080 y verificar `curl -f http://localhost:8080/healthz`.

## Edición

`site/index.html` contiene la página y sus estilos originales; `site/assets/` contiene las fotografías originales. Las fuentes de Google y los enlaces a redes sociales son externos. No se necesita compilación de frontend.

Documentación: https://coolify.io/docs/applications/builds/dockerfile

## Vista previa de redes y favicon

El build genera la imagen de compartir de 1200 × 630, favicon ICO, PNG 32 × 32 y Apple Touch Icon 180 × 180 desde `build-assets.sh`, `site/favicon.svg` y la foto original `site/assets/hero.jpg`. El contenedor final no requiere ImageMagick.

Nginx usa SSI para entregar `og:url`, `og:image`, `twitter:image` y canonical como URLs absolutas del host solicitado. El proxy de Coolify debe conservar el encabezado Host y enviar X-Forwarded-Proto; no se requieren variables de entorno ni un dominio fijo. No abrir el HTML directamente para probar estos metadatos: debe servirse a través de Nginx.

Tras desplegar, comprobar con `curl -fsS https://TU-DOMINIO/ | grep -E 'og:|twitter:|canonical'` y abrir `https://TU-DOMINIO/assets/og-hangar.jpg`. Si Facebook mantiene una vista anterior, volver a rastrear en https://developers.facebook.com/tools/debug/.
