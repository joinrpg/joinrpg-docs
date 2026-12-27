# joinrpg-docs

Linter warnings and errors:
Actions - Build sphinx docs job - Build static files step

## Локальная сборка

Нужен только запущенный Docker, Python ставить не требуется:

```bash
docker compose run --rm --build check   # та же проверка, что в CI: предупреждения считаются ошибками
docker compose up --build serve         # собрать сайт и открыть на http://localhost:8000
```

Чтобы увидеть новые правки в `serve`, остановите его (Ctrl+C) и запустите снова.
`serve` собирает только HTML, поэтому ссылок на PDF и epub в нём нет; `check` собирает и их.
Первый запуск долгий: собирается образ с зависимостями, включая LaTeX для PDF. Затем он пересобирается только при изменении `docs/requirements.txt` или `Dockerfile`.

## About

In this repository we have documentation for joinrpg. See http://docs.joinrpg.ru.
Maintainers: @tsareva, @dtrub
