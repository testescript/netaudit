mkdir -p netaudit/app/{api,core,services,scripts,models} \
         netaudit/data/{results,logs} \
         netaudit/tests \
         netaudit/static

touch netaudit/app/__init__.py
touch netaudit/app/main.py

# API Routes
touch netaudit/app/api/__init__.py
touch netaudit/app/api/routes_testes.py
touch netaudit/app/api/routes_historico.py
touch netaudit/app/api/routes_alertas.py

# Core
touch netaudit/app/core/config.py
touch netaudit/app/core/scheduler.py
touch netaudit/app/core/logger.py

# Services
touch netaudit/app/services/__init__.py
touch netaudit/app/services/test_runner.py
touch netaudit/app/services/alert_engine.py
touch netaudit/app/services/report_generator.py

# Scripts de Testes
touch netaudit/app/scripts/speedtest.py
touch netaudit/app/scripts/ping.py
touch netaudit/app/scripts/jitter.py
touch netaudit/app/scripts/packet_loss.py
touch netaudit/app/scripts/dns_check.py
touch netaudit/app/scripts/bufferbloat.py
touch netaudit/app/scripts/traceroute.py
touch netaudit/app/scripts/qos_monitor.py

# Modelos
touch netaudit/app/models/result_model.py
touch netaudit/app/models/alert_model.py
touch netaudit/app/models/ml_model.py

# Outros arquivos
touch netaudit/tests/test_routes.py
touch netaudit/static/index.html
touch netaudit/static/historico.html
touch netaudit/Dockerfile
touch netaudit/docker-compose.yml
touch netaudit/requirements.txt
touch netaudit/README.md
