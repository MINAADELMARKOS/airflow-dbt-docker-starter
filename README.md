# Python + DBT + Airflow Project

A production-ready data engineering environment using Apache Airflow and dbt, containerized via Docker.

## Project Structure

```
.
├── Dockerfile               # Unified multi-stage Dockerfile (airflow, airflow_simple, dbt)
├── docker-compose.yml       # Single compose with profiles (simple/full)
├── start.bat                # Windows start script (MODE: simple|full)
├── scripts/
│   ├── entrypoint.sh        # Airflow initialization
│   └── dbt-entrypoint.sh    # dbt initialization
├── dags/                    # Airflow DAGs
│   └── example_dbt_dag.py
├── dbt/                     # dbt project
│   ├── dbt_project.yml
│   ├── profiles/profiles.yml
│   ├── models/
│   └── tests/
├── requirements.txt         # Unified dependencies (providers, dbt, libs)
├── .gitignore
└── README.md                # This file
```

## Quick Start

### Prerequisites
- Docker Desktop running
- 8GB+ RAM available

### Start (Windows)
- Simple (single container):
  ```cmd
  start.bat
  ```
- Full (multi-service with Celery + dbt service):
  ```cmd
  start.bat full
  ```

### Start (CLI alternative)
- Simple profile:
  ```bash
  docker-compose --profile simple up -d --build
  ```
- Full profile:
  ```bash
  docker-compose --profile full up -d --build
  ```

### Access Services
- Airflow Web UI: http://localhost:8080 (admin/admin)
- Airflow Flower (full): http://localhost:5555
- PostgreSQL: localhost:5432 (airflow/airflow)

## Compose Profiles
- `simple`:
  - Single container with Airflow + dbt
  - Uses target `airflow_simple` from `Dockerfile`
- `full`:
  - Airflow webserver, scheduler, worker, flower, and dedicated `dbt` service
  - Uses targets `airflow` and `dbt`

## Running dbt
```bash
# Simple profile (inside airflow container)
docker-compose --profile simple exec airflow bash
cd /opt/airflow/dbt

# Full profile (dedicated dbt service)
docker-compose --profile full exec dbt bash
cd /opt/dbt

dbt debug
dbt deps
dbt run
dbt test
dbt docs generate
```

## Development Workflow
- Add DAGs to `dags/`
- Add dbt models under `dbt/models/`
- Use `requirements.txt` to pin dependencies

## Troubleshooting
- Rebuild everything:
  ```bash
  docker-compose down -v
  docker-compose --profile <simple|full> up -d --build
  ```
- Check logs:
  ```bash
  docker-compose --profile <simple|full> logs -f
  ```

## Notes
- Airflow base image: `apache/airflow:2.9.3-python3.11`
- Dependencies are unified in `requirements.txt`; Airflow core is provided by the base image.

## License
MIT
