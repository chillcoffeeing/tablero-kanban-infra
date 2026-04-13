# kanban-infra

Infraestructura Docker compartida para desarrollo local: Postgres, Redis y MinIO (S3-compatible).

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
| MinIO API| 9000 | endpoint S3 |
| MinIO UI | 9001 | http://localhost:9001 (minioadmin/minioadmin) |

El contenedor `minio-init` crea automáticamente el bucket `kanban-attachments`
con política pública de descarga al arranque y termina.

## Parar

```bash
docker compose down          # conserva datos
docker compose down -v       # borra volúmenes (reset total)
```

## Producción

Este compose es **solo para desarrollo**. En producción el backend apunta a
Postgres/Redis gestionados y AWS S3 real mediante variables de entorno
(`STORAGE_ENDPOINT` vacío, credenciales IAM, etc.).
