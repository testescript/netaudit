#!/bin/bash

echo "🚀 Iniciando sistema NETAUDIT..."

# Navega para a pasta onde está o código
cd "$(dirname "$0")/netaudit" || {
    echo "❌ Erro: pasta 'netaudit' não encontrada!"
    exit 1
}

# Verifica e cria o ambiente virtual se necessário
if [ ! -d "../venv" ]; then
    echo "📦 Ambiente virtual não encontrado. Criando..."
    python3 -m venv ../venv
fi

# Ativa o ambiente virtual
source ../venv/bin/activate

# Instala dependências
echo "🔄 Instalando dependências..."
pip install --upgrade pip
pip install -r ../requirements.txt

# Inicia o servidor FastAPI
echo "🟢 Iniciando servidor Uvicorn..."
PYTHONPATH=. uvicorn app.main:app --reload
