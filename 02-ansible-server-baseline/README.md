# 02 · Ansible: server baseline

Плейбук базовой настройки Ubuntu-серверов: hardening SSH, служебный пользователь с ключом и паролем из Ansible Vault, nginx с виртуальным хостом.

## Роли

| Роль | Что делает |
|---|---|
| `sshd` | Отключает вход по паролю и root-логин, включает вход по ключам. Каждая правка проверяется `sshd -t` до применения; перезапуск — через handler только при изменениях. Учитывает `sshd_config.d/` в облачных образах Ubuntu, где пароль включается заново |
| `users` | Создаёт пользователей из `group_vars`, добавляет в `sudo`, раскладывает SSH-ключи. Хеш пароля хранится в зашифрованном `vault.yml` |
| `nginx` | Ставит nginx, создаёт web root и vhost из шаблона, проверяет конфиг `nginx -t`, reload через handler |

## Запуск

```bash
ansible-galaxy collection install -r requirements.yml
cp inventory.example.yml inventory.yml
cp group_vars/all/vault.yml.example group_vars/all/vault.yml
ansible-vault encrypt group_vars/all/vault.yml   # пароль vault — в .vault_pass (в .gitignore)

ansible-playbook playbook.yml --check --diff     # dry-run
ansible-playbook playbook.yml
ansible-playbook playbook.yml --tags sshd        # только одна роль
```

> ⚠️ Перед запуском убедитесь, что ваш SSH-ключ уже есть на хостах — после роли `sshd` вход по паролю будет отключён.
