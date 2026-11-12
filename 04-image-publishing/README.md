# 04 · Image publishing & Docker Content Trust

Сборка собственного образа на базе [Whoogle](https://github.com/benbusby/whoogle-search), публикация в локальный registry и подписанная публикация в Docker Hub.

## Сборка и запуск

```bash
docker build -t my-whoogle:1.0 .
docker run -d --name whoogle -p 8080:5000 my-whoogle:1.0
```

## Публикация в локальный registry

```bash
docker run -d -p 5000:5000 --name registry registry:2.8.3
docker tag  my-whoogle:1.0 localhost:5000/my-whoogle:1.0
docker push localhost:5000/my-whoogle:1.0
curl http://localhost:5000/v2/_catalog
```

![push to local registry](screenshots/push-local-registry.jpg)

## Подписанная публикация (Docker Content Trust)

```bash
export DOCKER_CONTENT_TRUST=1
docker tag  my-whoogle:1.0 <dockerhub-user>/my-whoogle:1.0
docker push <dockerhub-user>/my-whoogle:1.0     # образ подписывается ключом репозитория
docker trust inspect --pretty <dockerhub-user>/my-whoogle:1.0
```

При включённом `DOCKER_CONTENT_TRUST` клиент отказывается делать `pull` неподписанных тегов — защита от подмены образа.

![signed push](screenshots/dct-signed-push.jpg)
