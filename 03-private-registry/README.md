# 03 · Private Docker Registry (TLS + Basic Auth)

Приватный Docker Registry за nginx-прокси: TLS-терминация, basic-аутентификация (bcrypt), сам registry наружу не опубликован.

```
docker client ──HTTPS:443──▶ nginx (TLS, auth_basic) ──▶ registry:5000 ──▶ volume
```

## Запуск

```bash
./scripts/init.sh registry.example.com admin   # self-signed cert + htpasswd
docker compose up -d
```

## Проверка: сборка и публикация образа

```bash
docker build -t registry.example.com/tornado-app:1.0 ./app
docker login registry.example.com
docker push registry.example.com/tornado-app:1.0

curl -u admin https://registry.example.com/v2/_catalog --cacert certs/registry.crt
# {"repositories":["tornado-app"]}
```

## Что сделано
- Registry доступен только через nginx — в compose у него нет `ports`.
- TLS 1.2/1.3, сертификат с SAN (без SAN современный Docker его не принимает).
- `client_max_body_size 0` — без него push больших слоёв падает с `413`.
- Заголовок `Docker-Distribution-Api-Version` и проброс `X-Forwarded-*`.
- Ключи и пароли генерируются скриптом и исключены из git.
- Тестовое приложение (`app/`) на Tornado работает от непривилегированного пользователя.
