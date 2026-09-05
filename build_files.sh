#!/bin/bash
set -e

echo "==> Creating staticfiles directory..."
mkdir -p staticfiles

echo "==> Installing Python dependencies..."
python3 -m pip install -r requirements.txt --break-system-packages || pip install --break-system-packages -r requirements.txt || pip install -r requirements.txt

echo "==> Collecting static files..."
python3 manage.py collectstatic --noinput --clear || true

echo "==> Applying database migrations (if database configured)..."
python3 manage.py migrate --noinput || true

echo "==> Build finished successfully."
