# NETAUDIT - Sistema de Auditoria e Diagnóstico de Rede

Bem-vindo ao **NETAUDIT**, uma aplicação web profissional de monitorização e diagnóstico de redes, desenvolvida em Python com FastAPI, SQLite e visualização avançada com Chart.js e DataTables.

---

## 📦 Estrutura do Projeto

```
netaudit/
├── app/
│   ├── api/                  # Endpoints FastAPI
│   ├── core/                 # Configurações e utilitários
│   ├── models/               # Modelos e esquemas de dados
│   ├── scripts/              # Scripts de testes (ping, jitter, etc.)
│   ├── services/             # Lógica de negócio e banco de dados
│   ├── main.py               # Ponto de entrada FastAPI
│   └── __init__.py
├── static/                   # Interface HTML e arquivos JS
│   ├── index.html
│   ├── velocidade.html
│   ├── historico.html
│   ├── historico_qualidade.html
├── data/                     # Logs e resultados salvos
├── requirements.txt          # Dependências
├── Dockerfile / docker-compose.yml
└── README.md
```

---

## 🚀 Como executar localmente

### Pré-requisitos

- Python 3.10+
- (Opcional) Docker

### Passos

```bash
# Clonar o projeto
git clone https://github.com/seuprojeto/netaudit.git
cd netaudit

# Ativar o ambiente virtual
python3 -m venv venv
source venv/bin/activate

# Instalar dependências
pip install -r requirements.txt

# Rodar o servidor
uvicorn app.main:app --reload
```

Acesse em: [http://127.0.0.1:8000/static/index.html](http://127.0.0.1:8000/static/index.html)

---

## 🧪 Testes disponíveis

Cada script em `scripts/` realiza um tipo de teste de rede. Os principais são:

- `ping.py`, `jitter.py`, `packet_loss.py`, `speedtest.py`
- `dns_check.py`, `http_check.py`, `bufferbloat.py`
- `ssl_quality`, `wifi_signal`, `voip_quality`, `vpn_check`, `qos_monitor`

Todos os resultados são salvos no SQLite para histórico e visualização posterior.

---

## 📊 Funcionalidades da Interface

- **Velocidade** (`velocidade.html`): gráfico de download/upload com metas contratadas
- **Histórico** (`historico.html`): tabela com todos os testes realizados
- **Gráficos por Qualidade** (`historico_qualidade.html`): gráficos separados por tipo de teste, coloridos por qualidade

---

## 📁 Armazenamento dos Resultados

Os testes geram entradas no banco de dados SQLite com os seguintes campos:

- `timestamp`, `tipo`, `download`, `upload`, `ping`, `jitter`, `perda`, entre outros.

A API `/api/historico` permite listar e filtrar os dados por tipo de teste.

---

## 🧰 Scripts de Testes

Cada teste é modular e pode ser acionado por rota FastAPI como:

```
GET /api/run?tipo=ping
POST /api/anacom  (com parâmetros de velocidade contratada)
```

---

## 📌 Observações

- Projeto pensado para uso prático por técnicos de rede ou supervisores de TI
- Design modular: fácil adicionar novos testes ou alterar os existentes
- Interface clara e colorida para leitura rápida dos resultados

---

## 📞 Contato

Criado por Diogo + Assistência do Software Architect GPT  
Ideal para supermercados, ISPs, escolas ou ambientes que precisam de diagnósticos simples e visuais.

---

> **"Redes mais rápidas. Menos dúvidas. Diagnóstico claro."**
# netaudit
# netaudit
