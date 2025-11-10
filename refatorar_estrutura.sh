#!/bin/bash
set -e

echo "📦 Criando nova estrutura de diretórios..."
mkdir -p app/{api,models,scripts,services,core}
mkdir -p docs
mkdir -p tests
mkdir -p data

echo "📁 Movendo arquivos existentes..."
mv create_tables.py reset_db.py dashboard.py app/scripts/ 2>/dev/null || true
mv app/main.py app/__init__.py app/
mv static/ .
mv tests/test_routes.py tests/
mv Docs/* docs/
rmdir Docs/

echo "🗃️ Unificando bancos SQLite..."
for db_file in data/results/*.db data/*.db app/*.db; do
  if [[ -f "$db_file" && "$db_file" != "data/netaudit.db" ]]; then
    cp "$db_file" "data/netaudit.db"
    break
  fi
done
rm -f app/*.db data/*.db data/results/*.db 2>/dev/null || true

echo "✅ Estrutura reorganizada com sucesso!"
