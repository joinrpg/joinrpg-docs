# CLAUDE.md

Этот файл содержит инструкции для Claude Code (claude.ai/code) при работе с кодом этого репозитория.

## Назначение репозитория

Этот репозиторий содержит пользовательскую документацию JoinRpg (платформа для организации ролевых игр/LARP), собираемую через Sphinx и публикуемую на http://docs.joinrpg.ru. Весь контент документации — на русском языке.

## Команды сборки

Основной способ локальной проверки — Docker (из корня репозитория), локальный Python не нужен:

```bash
docker compose run --rm --build check   # та же проверка, что в CI (site с -W: HTML, PDF и epub), всегда чистая сборка
docker compose up --build serve         # сборка и просмотр на http://localhost:8000
```

Версия Python задана в трёх местах, меняйте их вместе: `.python-version` (его читают workflow), `Dockerfile`, `.readthedocs.yaml`.

Без Docker нужен Python 3.13 и `make`; установка зависимостей и сборка HTML из каталога `docs/`:

```bash
pip install -r docs/requirements.txt
cd docs
make html        # сборка HTML в docs/_build/html
make html-all    # дополнительно собирает копию для старых URL в docs/_build/html/ru/latest
make site        # html-all плюс PDF и epub в docs/_build/html (используется в CI, нужен LaTeX)
make linkcheck   # проверка внешних ссылок
make dummy       # проверка синтаксиса исходников без генерации результата
```

Тестов нет; корректность проверяется успешной сборкой Sphinx без предупреждений/ошибок (см. ниже).

## CI / деплой

- `.github/workflows/dev-deploy.yml`: запускается при каждом push в ветки, отличные от master, собирает через `make site`, синхронизирует с `docs.dev.joinrpg.ru` (Yandex S3).
- `.github/workflows/prod-deploy.yml`: запускается при push в `master`, собирает через `make site`, синхронизирует с `docs.joinrpg.ru` (Yandex S3).
- Шаг "Build static files" в этих workflow — место, где видны предупреждения/ошибки линтера и сборки — проверяйте его при падении сборки (см. README). Sphinx запускается там с `-W`: любое предупреждение валит сборку, и деплоя не будет. Проверить так же локально: `docker compose run --rm --build check`.
- PDF и epub публикуются в корне сайта под именем с датой сборки (`/joinrpg.2026.12.27.pdf`), а `/joinrpg.pdf` и `/joinrpg.epub` — копии последней версии (не редирект: Yandex S3 отклоняет `x-amz-website-redirect-location` с ошибкой 501), ссылки на них — в `docs/_templates/downloads.html`; они видны только в сборке `make site`. Пакеты LaTeX перечислены в `Dockerfile` и обоих workflow, меняйте их вместе.
- Расширения картинок пишите строчными (`.png`, `.jpg`): с `.PNG` и `.JPG` сборка epub выдаёт предупреждение и падает.
- `.readthedocs.yaml` настраивает аналогичную сборку на Read the Docs (HTML, PDF, epub) с использованием `docs/conf.py` и `docs/requirements.txt`.

## Архитектура контента

- `docs/conf.py` — конфигурация Sphinx. Важные особенности: `language = 'ru'`, в качестве исходных форматов принимаются и `.rst`, и `.md` (через `CommonMarkParser` из `recommonmark`), а `howto-doc.md`/`markdown.md` исключены из сборки (это мета-документация о самой документации, а не контент docs/*.rst).
- `docs/index.rst` — корневой toctree; в нём перечислены разделы верхнего уровня в порядке отображения (medical_info, register, for_players, project, characters, fields, communication, finance, online_payment, accommodation, groups, plot, schedule, checkin, api, personal_data_policy).
- Каждый раздел верхнего уровня — это каталог внутри `docs/` со своим `index.rst`, содержащим вложенный `.. toctree::` со списком страниц раздела (по имени файла, без расширения). Страницы внутри раздела могут быть `.rst` или `.md` — оба формата рендерятся одинаково.
- Чтобы добавить новую страницу: создайте файл `.rst`/`.md` в каталоге соответствующего раздела, затем добавьте его имя (без расширения) в toctree файла `index.rst` этого раздела. Полное руководство по написанию документации (на русском) — в `docs/howto-doc.md`, заметки по синтаксису Markdown — в `docs/markdown.md`.
- `docs/_extra/` копируется в корень сайта как есть. Там лежит `llms.txt` — краткий путеводитель для ИИ-агентов; если переименовали страницу, на которую он ссылается, поправьте ссылку: сборка её не проверяет.
- В глобальное оглавление (боковую панель) попадают только первые два уровня заголовков страницы; более глубокие заголовки видны только при просмотре самой страницы.
