# Project 3: Cloud Monitoring, Alerting & Incident Response

## Objective

Build a practical observability lab that collects host, container, and application availability metrics; visualizes them; evaluates alert rules; and supports repeatable incident-response exercises.

This phase runs locally with Docker Compose. It does not create AWS resources or claim CloudWatch integration.

## Architecture

- **Prometheus:** scrapes metrics and evaluates alert rules.
- **Grafana:** dashboards and metric exploration.
- **Alertmanager:** receives and groups Prometheus alerts.
- **Node Exporter:** Linux host metrics.
- **cAdvisor:** container resource metrics.
- **Blackbox Exporter:** HTTP availability probes.
- **Demo Nginx service:** application endpoint used for availability checks.

## Repository layout

```text
cloud-monitoring-incident-response/
├── alertmanager/
│   └── alertmanager.yml
├── blackbox/
│   └── blackbox.yml
├── grafana/
│   └── provisioning/
│       └── datasources/
│           └── prometheus.yml
├── prometheus/
│   ├── alerts.yml
│   └── prometheus.yml
├── .env.example
├── .gitignore
├── docker-compose.yml
└── README.md
```

## Prerequisites

- Docker Engine with the Docker Compose plugin.
- At least 4 GB of memory available to Docker is recommended.
- Ports 3000, 8081, 9090, 9093, 9100, 9115, and 8085 should be available on the host.

## Start the lab

From this directory:

```bash
cp .env.example .env
docker compose config
docker compose up -d
docker compose ps
```

Open these local endpoints:

| Service | URL |
|---|---|
| Grafana | http://localhost:3000 |
| Prometheus | http://localhost:9090 |
| Alertmanager | http://localhost:9093 |
| Demo application | http://localhost:8081 |
| Blackbox Exporter | http://localhost:9115 |

Grafana's initial local credentials are documented in `.env.example`. Change the password before using this lab beyond a local machine. Services bind to localhost, not all network interfaces.

## Validation performed

The following checks were completed in the local WSL2/Docker environment:

- `docker compose config` completed successfully.
- All seven Compose services started; cAdvisor reported healthy.
- All expected Prometheus scrape targets were reported UP.
- Grafana connected successfully to the provisioned Prometheus data source.
- Grafana Explore returned results for `up` and the Node Exporter CPU utilization query.
- The Blackbox HTTP probe returned `probe_success = 1` while the demo web service was available.

Useful PromQL checks:

```promql
up
probe_success
100 - (avg by (instance) (rate(node_cpu_seconds_total{mode="idle"}[5m])) * 100)
```

## Grafana dashboard

A Grafana dashboard was built with these panels and PromQL queries:

| Panel | Query | Visualization |
|---|---|---|
| CPU Utilization | `100 - (avg by (instance) (rate(node_cpu_seconds_total{mode="idle"}[5m])) * 100)` | Time series |
| Memory Utilization | `100 * (1 - (node_memory_MemAvailable_bytes / node_memory_MemTotal_bytes))` | Time series |
| Container Memory Usage | `container_memory_usage_bytes` | Time series |
| Application Availability | `probe_success` | Stat (1 = UP, 0 = DOWN) |

The dashboard is configured locally in Grafana; its UI state is not stored in this repository. The PromQL expressions are documented here so the panels can be recreated.

## Incident exercises and observed results

### 1. Demo web service unavailable

Commands:

```bash
docker compose stop demo-web
```

Observed:
- The Blackbox probe changed from `probe_success = 1` to `probe_success = 0`.
- The `WebProbeFailed` alert reached **Firing** in Prometheus.
- After recovery with the command below, the probe returned to `1` and the alert returned to **Inactive**.

```bash
docker compose start demo-web
```

### 2. Node Exporter unavailable

Commands:

```bash
docker compose stop node-exporter
```

Observed:
- `up{job="node-exporter"}` changed to `0`.
- After recovery with the command below, the query returned to `1`.

```bash
docker compose start node-exporter
```

The Node Exporter metric failure and recovery were verified. The alert's firing state was not separately recorded as evidence.

### 3. Container resource inspection

Use Grafana Explore to inspect CPU and memory metrics. A controlled resource-pressure test remains future work.

## Alert notification scope

Prometheus alert rules are evaluated and Prometheus sends alerts to the local Alertmanager instance. The current Alertmanager configuration uses a local receiver without an email, Slack, or other external notification integration. Alert firing in Prometheus is verified; delivery of external notifications is not configured or claimed.

## Troubleshooting commands

```bash
docker compose ps
docker compose logs --tail=100 <service>
docker stats
curl -I http://localhost:8081
```

- If a target is DOWN, check the Prometheus target's error, service name, port, and shared Compose network.
- If Grafana has no data, check Prometheus targets and the provisioned data-source status.
- If a port is already in use, identify the process with `ss -lntp` and change the host-side port mapping.
- On Docker Desktop/WSL2, cAdvisor or host metrics can vary depending on the Docker engine and available host mounts. Treat unavailable metrics as an environment limitation to diagnose, not as a successful test.

## Security and cost

- This local lab does not create AWS resources and therefore does not incur AWS infrastructure charges.
- Container images are pulled from their upstream publishers; review and pin image versions/digests before production use.
- Local endpoints bind to `127.0.0.1`; do not expose monitoring interfaces publicly without authentication, TLS, and network controls.
- The sample Grafana password is for local learning only. Replace it in `.env` and never commit real credentials.

## Current status

- [x] Initial monitoring configuration and Docker Compose stack committed.
- [x] Docker Compose configuration validated locally.
- [x] All expected Prometheus targets verified UP.
- [x] Grafana Prometheus data source and Explore metrics verified.
- [x] Grafana dashboard panels created for CPU, memory, container memory, and application availability.
- [x] Application-down probe failure, alert firing, and recovery verified.
- [x] Node Exporter scrape failure and metric recovery verified.
- [ ] Node Exporter alert firing and recovery separately recorded.
- [ ] Active Alerts summary panel and final dashboard layout verified.
- [ ] Container resource-pressure exercise completed.
- [ ] External notification integration configured and tested.

## Future extensions

- Integrate AWS CloudWatch metrics and alarms when an AWS account is available.
- Add dashboards for EC2, ALB, Auto Scaling, and application metrics.
- Add notification integrations after configuring secure credentials.
- Add runbooks and an incident report with captured evidence.
