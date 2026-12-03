# Facturación Effective - Frontend

Frontend web del sistema de facturación (Angular, **versión compilada**).

> [!IMPORTANT]
> El código fuente original de Angular (`src/`, `angular.json`) no está disponible.
> Este repositorio contiene el **build de producción** que se ejecuta actualmente
> (copiado de `C:\Apache24\htdocs`, compilado el 15/01/2022). Se puede desplegar y configurar,
> pero no modificar la lógica de pantallas.

## Estructura

```
dist/                         # Aplicación lista para servir (Apache / Nginx / IIS)
  index.html
  main.*.js, polyfills.*.js, runtime.*.js
  assets/
    config/config.example.json   # Plantilla de configuración (se versiona)
    config/config.json           # Configuración real (NO se versiona)
    images/                      # Logos y fondo
deploy/
  apache-facturacion.conf     # Ejemplo de configuración de Apache
```

## Configuración

Copiar `dist/assets/config/config.example.json` a `dist/assets/config/config.json` y ajustar:

| Clave | Descripción |
|---|---|
| `ip` | URL del backend, p. ej. `http://localhost` |
| `port` | Puerto del backend (por defecto `9090`) |
| `invoice_status`, `get_xml`, `ws_envios_dian` | Endpoints del proveedor de facturación electrónica (DIAN) |
| `key_invoice` | Llave del proveedor de facturación electrónica |

## Despliegue con Apache (Windows)

1. Apuntar el `DocumentRoot` de Apache a la carpeta `dist/` (ver `deploy/apache-facturacion.conf`).
2. Reiniciar el servicio: `Restart-Service EffectiveSoftwareClient` (PowerShell como administrador).
3. Abrir http://localhost

Dependencias cargadas por CDN en `index.html` (requieren internet): Bootstrap 4, Font Awesome 5, jQuery 3.5, Popper, Firebase 5.9.
