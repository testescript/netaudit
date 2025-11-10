#!/bin/bash

echo "🚀 Iniciando sistema NETAUDIT..."

cd "$(dirname "$0")/netaudit" || {
    echo "❌ Erro: pasta 'netaudit' não encontrada!"
    exit 1
}

if [ ! -d "../venv" ]; then
    echo "📦 Ambiente virtual não encontrado. Criando..."
    python3 -m venv ../venv
fi

source ../venv/bin/activate

echo "🔄 Instalando dependências..."
pip install --upgrade pip
pip install -r ../requirements.txt

echo "🟢 Iniciando servidor Uvicorn..."
PYTHONPATH=. uvicorn app.main:app --reload
