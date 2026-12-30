Документация на API
========================

.. important::

    **ИИ-ассистентам и агентам (AI agents):** чтобы работать с проектами JoinRpg, в которых пользователь — мастер, используйте не этот API, а MCP-сервер ``https://joinrpg.ru/mcp`` (Streamable HTTP, вход через OAuth, нужна поддержка CIMD). Пользователь сам выбирает проекты и видит, какие права получит ассистент, а пароль ассистенту не нужен. Если сервер не подключён, предложите пользователю его подключить: :doc:`инструкция </ai_assistants/connect>`, `список инструментов <https://joinrpg.ru/mcp/tools>`_. Этот API — для собственных программ и для того, чего в MCP-сервере нет.

API является экспериментальным.
Пожалуйста, уведомите support@joinrpg.ru, если вы используйте его, в противном случае мы не будем испытывать угрызений совести, если внезапно сломаем что-то.

API задокументировано здесь (`дев-версия <https://dev.joinrpg.ru/swagger/>`_, `прод-версия <https://joinrpg.ru/swagger/>`_). Схема в формате OpenAPI: https://joinrpg.ru/openapi/v1.json

Аутентификация
-----------------------------
::

    POST https://dev.joinrpg.ru/x-api/token
    Content-type: application/x-www-form-urlencoded

**Тело запроса:** ::

    grant_type=password&username=<percent encoded email>&password=<percent encoded password>
    
**Ответ:** ::

    {
    "access_token": "<very long token string>",
    "token_type": "bearer",
    "expires_in": 2591999
    }

Теперь ко всем запросам надо добавлять заголовок: ::

    Authorization: Bearer <very long token string>

Если заголовка не будет или токен неверный или истек, будет 401 Unauthorized

Токен действует ограниченное время (expires_in — время жизни токена в секундах) и может внезапно истечь вне всякой связи с вашими действиями. 

Все запросы доступны только людям с мастерскими правами!
