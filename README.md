# DevOps Labs

Небольшие самостоятельные проекты по отдельным DevOps-темам. Каждая папка запускается независимо и содержит свой README.

| # | Проект | Стек | Кратко |
|---|---|---|---|
| 01 | [monitoring-stack](01-monitoring-stack) | Prometheus, VictoriaMetrics, Grafana, Consul, Docker Compose, Python | Мониторинг с service discovery через Consul, long-term storage и Grafana provisioning |
| 02 | [ansible-server-baseline](02-ansible-server-baseline) | Ansible, Ansible Vault, nginx | Hardening SSH, пользователи с ключами, nginx vhost — идемпотентно, с валидацией конфигов |
| 03 | [private-registry](03-private-registry) | Docker Registry, nginx, OpenSSL | Приватный registry за nginx с TLS и basic auth |
| 04 | [image-publishing](04-image-publishing) | Docker, Docker Content Trust | Сборка образа, push в локальный registry и подписанный push в Docker Hub |

Более крупные проекты:
- [devops-infra-platform](https://github.com/midnight215/devops-infra-platform) — Terraform + Ansible в Yandex Cloud: Consul, мониторинг, EFK, CI/CD
- [linux-pki-vpn-monitoring](https://github.com/midnight215/linux-pki-vpn-monitoring) — собственный CA, OpenVPN, мониторинг и бэкапы, упакованные в deb-пакеты
