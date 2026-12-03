# Facturación Effective - Backend

API REST del sistema de facturación: **Node.js + Express + PostgreSQL**.

> [!IMPORTANT]
> El código fuente original en TypeScript no está disponible. `src/` contiene el JavaScript
> compilado que corre hoy en producción (antes en `C:\facturacion\build`), limpio de duplicados
> y con las credenciales movidas a `.env`. Ese JavaScript se puede leer y modificar sin problema.

## Requisitos

- Node.js 16 o superior (en producción corre 16.6.1)
- PostgreSQL 13
- pm2 (`npm install -g pm2`) para dejarlo corriendo como servicio

## Instalación

```powershell
npm install
copy .env.example .env      # completar las contraseñas
npm start                   # http://localhost:9090
```

### Producción con pm2

```powershell
pm2 start ecosystem.config.js
pm2 save
```

## Variables de entorno (`.env`)

| Variable | Descripción | Por defecto |
|---|---|---|
| `PORT` | Puerto HTTP | `9090` |
| `DB_HOST` / `DB_PORT` | Servidor PostgreSQL | `localhost` / `5432` |
| `DB_NAME` | Base de datos | `facturacion_local` |
| `DB_USER` / `DB_PASSWORD` | Credenciales BD | `facturacion` / — |
| `DB_SSL` | `true` para BD en la nube | `false` |
| `MAIL_HOST` / `MAIL_PORT` | SMTP para envío de facturas | `mail.effectivesoftware.com.co` / `465` |
| `MAIL_USER` / `MAIL_PASSWORD` | Cuenta SMTP | — |

## Estructura

```
src/
  index.js          # Arranque del servidor Express y registro de rutas
  env.js            # Carga del archivo .env (sin dependencias)
  keys.js           # Configuración (BD y correo) a partir de variables de entorno
  database.js       # Conexión a PostgreSQL (pg.Client)
  routes/           # Definición de endpoints por módulo
  controllers/      # Lógica de cada endpoint (SQL)
  repository/       # Mapeo de entidades
  public/images/    # Imágenes usadas en correos
resources/img/      # Imágenes subidas por los usuarios (no se versiona)
database/
  schema.sql        # Esquema ACTUAL exportado de la BD de producción (pg_dump --schema-only)
  scripts/          # Scripts históricos de creación (1..4) y actualización (6)
  backups/          # Respaldos completos con datos (NO se versionan)
docs/               # Notas del despliegue original
```

## Módulos / endpoints

`/usuario`, `/empresa`, `/cliente`, `/proveedor`, `/producto`, `/documento`, `/documentoDetalle`,
`/marca`, `/informeDiario`, `/empleado`, `/api` (envío de correo), `/abono`, `/cuentasContables`,
`/bono`, `/traslados`.

## Base de datos

Crear una base nueva a partir del esquema actual:

```powershell
psql -U postgres -c "CREATE USER facturacion PASSWORD '...';"
psql -U postgres -c "CREATE DATABASE facturacion_local OWNER facturacion;"
psql -U facturacion -d facturacion_local -f database/schema.sql
```

Restaurar un respaldo completo (con datos):

```powershell
pg_restore -U facturacion -d facturacion_local --no-owner database/backups/<archivo>.backup
```

Generar un respaldo nuevo:

```powershell
pg_dump -U facturacion -d facturacion_local -Fc -f database/backups/facturacion_local_AAAAMMDD.backup
```
