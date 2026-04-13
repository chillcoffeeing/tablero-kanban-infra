#!/bin/sh
set -eu

BUCKET="${MINIO_BUCKET:-kanban-attachments}"
ALIAS="local"

mc alias set "$ALIAS" http://minio:9000 "$MINIO_ROOT_USER" "$MINIO_ROOT_PASSWORD"

if mc ls "$ALIAS/$BUCKET" >/dev/null 2>&1; then
  echo "Bucket '$BUCKET' already exists."
else
  mc mb "$ALIAS/$BUCKET"
  echo "Bucket '$BUCKET' created."
fi

mc anonymous set download "$ALIAS/$BUCKET"
echo "Public download policy set on '$BUCKET'."
