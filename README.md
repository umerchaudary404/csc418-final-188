# csc418-final-188 — ShopCalc CI/CD and Monitoring

CSC418 DevOps for Cloud Computing, Final Lab — Umer Khalid, FA23-BSE-188

## Personal parameters (N = 188)

- Application port: **8188** (8000 + 188)
- Score formula: **score(x) = 10x + 6** (K = 188 mod 9 + 2 = 10, C = 188 mod 13 = 6)
- HighCPU threshold: **60 %** (60 + 5 × (188 mod 4))
- Prometheus scrape interval: **20 s** (188 mod 3 = 2)
- Image and container name: **shopcalc-188**

## Layout

- `src/` — Java app (`/score?x=` added) and JUnit tests
- `Dockerfile` — Java 17 runtime image
- `.github/workflows/ci.yml` — test, then amd64/arm64 image build
- `Jenkinsfile` — build → test → package → image → approve → deploy → smoke test
- `ansible/` — playbook, Jinja2 templates and systemd units for node_exporter + Prometheus
- `scripts/ec2-setup.sh` — one-time instance setup

## Endpoints

`/`, `/health`, `/add`, `/subtract`, `/multiply`, `/divide`, `/score?x=`, `/metrics`
