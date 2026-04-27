# kanban-infra

Infraestructura Docker compartida para desarrollo local: Postgres y Redis.

## Uso

```bash
cp .env.example .env
docker compose up -d
```

Servicios expuestos en `localhost`:

| Servicio | Puerto | Notas |
|----------|--------|-------|
| Postgres | 5432 | user/password/db: `kanban` |
| Redis    | 6379 | sin auth |

## Parar

```bash
docker compose down          # conserva datos
docker compose down -v       # borra volúmenes (reset total)
```

## Producción

Este compose es **solo para desarrollo**. En producción el backend apunta a
Postgres/Redis gestionados y AWS S3 real mediante variables de entorno
(`STORAGE_ENDPOINT` vacío, credenciales IAM, etc.).
