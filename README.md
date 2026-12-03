# Ferretería - Sistema de facturación

Sistema de facturación e inventario (Facturación Effective), separado en dos proyectos:

| Carpeta | Descripción | Tecnología |
|---|---|---|
| [`backend/`](backend/README.md) | API REST | Node.js 16 + Express + PostgreSQL 13 |
| [`frontend/`](frontend/README.md) | Aplicación web (build de producción) | Angular, servido por Apache |

## Arquitectura

```
Navegador ──► Apache :80 (frontend/dist) ──► API Node :9090 (backend) ──► PostgreSQL :5432 (facturacion_local)
```

## Puesta en marcha rápida

```powershell
# 1. Base de datos: restaurar respaldo o crear desde backend/database/schema.sql
# 2. Backend
cd backend
npm install
copy .env.example .env        # completar contraseñas
pm2 start ecosystem.config.js
pm2 save
# 3. Frontend
copy frontend\dist\assets\config\config.example.json frontend\dist\assets\config\config.json
#    apuntar Apache a frontend/dist (ver frontend/deploy/apache-facturacion.conf)
```

> [!NOTE]
> Los archivos con credenciales (`backend/.env`, `frontend/dist/assets/config/config.json`)
> y los respaldos de base de datos **no se versionan**.
