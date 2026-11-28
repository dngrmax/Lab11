# Развёртывание OpenCart 1.5.4.1.1

## Требования

- Docker
- Docker Compose

## Установка и запуск

1. Скачать проект и перейти в его корневую директорию.

2. Поместить исходные файлы OpenCart в каталог `opencart`, а дамп базы данных — в каталог `dumps`.

3. Создать файл `.env` и указать пароли:

```env
DB_ROOT_PASSWORD=change-this-local-root-password
DB_PASSWORD=change-this-local-app-password
MYSQL_DATABASE=db
MYSQL_USER=user
```

4. Собрать и запустить контейнеры:

```bash
   docker compose up -d --build
```

5. Импортировать дамп базы данных:

```bash
docker compose exec -T db sh -c 'mysql -u"$MYSQL_USER" -p"$MYSQL_PASSWORD" "$MYSQL_DATABASE"' < dumps/opencart_local.sql
```

6. В файлах `opencart/config.php` и `opencart/admin/config.php` указать параметры подключения к базе данных:

   - Сервер БД: `db`
   - Пользователь: `ocstore`
   - Пароль: значение `DB_PASSWORD` из файла `.env`
   - Имя БД: `oc`

## Доступ к сервисам

| Сервис | Адрес |
|---|---|
| OpenCart | http://localhost:18080 |
| Панель администратора | http://localhost:18080/admin/ |
| phpMyAdmin | http://localhost:18081 |

## Просмотр логов

```bash
docker compose logs -f
```

## Остановка приложения

```bash
docker compose down
```

Данные базы сохраняются в именованном томе `dbdata`.

## Повторный запуск

```bash
docker compose up -d
```

## Удаление контейнеров и данных

```bash
docker compose down -v
```

**Внимание:** выполнение данной команды приведёт к удалению тома и всех данных базы.
