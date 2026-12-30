# Project 3: Cloud Monitoring, Alerting & Incident Response

## Objective

Build a practical observability lab that collects host, container, and application availability metrics; visualizes them; evaluates alert rules; and supports a repeatable incident-response exercise.

This first phase runs locally with Docker Compose. It does not create AWS resources or claim CloudWatch integration.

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

## First validation

```bash
docker compose ps
docker compose logs --tail=50 prometheus
docker compose logs --tail=50 grafana
```

In Prometheus, open **Status → Targets** and confirm targets become UP. Query:

```promql
up
```

Then check the HTTP probe:

```promql
probe_success
```

In Grafana, add or use the provisioned Prometheus data source and explore `up`, `node_cpu_seconds_total`, and `container_memory_usage_bytes`.

## Incident exercises

Do these only after the base stack is running and healthy.

1. **Application unavailable:** stop the demo service with `docker compose stop demo-web`. Confirm the blackbox probe fails and the `WebProbeFailed` alert fires. Restore it with `docker compose start demo-web`.
2. **Exporter unavailable:** stop Node Exporter with `docker compose stop node-exporter`. Confirm the target becomes DOWN and `NodeExporterDown` fires. Restore it with `docker compose start node-exporter`.
3. **Container resource pressure:** inspect CPU and memory metrics in Grafana. We will add a controlled resource-pressure test after baseline validation.

For each incident, record the symptom, alert, investigation commands, root cause, remediation, and recovery evidence. Do not report an alert as tested until its firing and recovery have actually been observed.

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
- [ ] Docker Compose configuration validated locally.
- [ ] All expected Prometheus targets verified UP.
- [ ] Grafana dashboards and metrics verified.
- [ ] Application-down alert observed and recovery verified.
- [ ] Exporter-down alert observed and recovery verified.

## Future extensions

- Integrate AWS CloudWatch metrics and alarms when an AWS account is available.
- Add dashboards for EC2, ALB, Auto Scaling, and application metrics.
- Add notification integrations after configuring secure credentials.
- Add runbooks and an incident report with captured evidence.
