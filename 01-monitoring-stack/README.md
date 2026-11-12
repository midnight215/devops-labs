# 01 · Monitoring stack: Prometheus + VictoriaMetrics + Grafana + Consul SD

Стек мониторинга в Docker Compose: Prometheus находит цели через Consul service discovery, пишет метрики в VictoriaMetrics (long-term storage), Grafana поднимается с готовыми datasource и дашбордом через provisioning.

```mermaid
flowchart LR
    app[demo_app<br/>Flask + prometheus_client] -- register --> consul[Consul]
    ne[node_exporter] -- register --> consul
    consul -- consul_sd --> prom[Prometheus]
    prom -- scrape --> app
    prom -- scrape --> ne
    prom -- remote_write --> vm[(VictoriaMetrics)]
    vm --> graf[Grafana]
```

## Запуск

```bash
cp .env.example .env        # задать пароль Grafana
docker compose up -d --build
```

| Сервис | URL |
|---|---|
| Prometheus | http://localhost:9090/targets |
| Consul UI | http://localhost:8500 |
| Grafana | http://localhost:3000 — дашборд *Node Exporter / VictoriaMetrics* |
| VictoriaMetrics | http://localhost:8428/vmui |

Нагрузка на приложение: `for i in $(seq 200); do curl -s localhost:8000 >/dev/null; done`

## Что внутри
- **demo_app** — Flask-приложение с метриками `demo_app_requests_total` (counter) и `demo_app_request_duration_seconds` (histogram).
- **Consul** регистрирует `app` и `node_exporter` с HTTP health-check'ами (`consul/config/*.json`).
- **Prometheus** — static-цели + `consul_sd_configs` с relabeling (`service`, `tags`); `remote_write` в VictoriaMetrics.
- **Grafana** — datasource и дашборд (CPU, RAM, диск, сеть, RPS и p95 latency приложения) разворачиваются автоматически.
- Версии образов закреплены, пароль Grafana — из `.env`.

## Скриншоты

| | |
|---|---|
| ![targets](screenshots/prometheus-targets.jpg) Prometheus targets | ![consul](screenshots/consul-services.jpg) Сервисы в Consul |
| ![grafana](screenshots/grafana-node-dashboard.jpg) Дашборд Node Exporter / VictoriaMetrics | |
