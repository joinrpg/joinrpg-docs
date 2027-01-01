Как подключить: общие сведения
==============================

Самый простой способ: напишите своему ассистенту

    Расскажи, как подключить MCP-сервер https://joinrpg.ru/mcp

Если это не сработало или хочется разобраться в деталях, читайте дальше.

Почему важно, в какой программе вы работаете
--------------------------------------------

ИИ-ассистент состоит из двух частей:

* **Модель** понимает вопрос и сочиняет ответ. Это GPT, Claude, DeepSeek, Qwen.
* **Программа** — сайт или приложение, где вы пишете вопросы. Она передаёт их модели и по её просьбе обращается к внешним сервисам. По-английски такую программу называют *harness*, по-русски иногда говорят «обвязка».

К JoinRpg подключается программа, и от неё зависит, получится ли это. Например, на сайте DeepSeek добавить свой сервер нельзя, а в OpenCode можно, даже если выбрать в нём модель DeepSeek.

Что должна уметь программа
--------------------------

.. list-table::
    :header-rows: 1
    :widths: 20 80

    * - Требование
      - Что это значит
    * - **MCP**
      - Программа позволяет добавить свой MCP-сервер по адресу в интернете (remote MCP, Streamable HTTP). Если есть только каталог готовых подключений, этого недостаточно
    * - **OAuth**
      - Программа отправляет вас войти на сайт JoinRpg и не просит ваш пароль
    * - **CIMD**
      - Client ID Metadata Documents — способ, которым программа представляется нашему серверу: она даёт ссылку на страницу с описанием себя. Предварительно регистрировать её у нас не нужно

Чаще всего не хватает CIMD: это новая часть стандарта. Некоторые программы вместо неё умеют только более старый способ — DCR (динамическую регистрацию клиентов). JoinRpg его не поддерживает.

.. _ai-clients-status:

Что мы проверяли
----------------

Состояние на 1 января 2027 года. С тех пор что-то могло измениться.

.. list-table::
    :header-rows: 1
    :widths: 34 22 44

    * - Программа
      - Состояние
      - Примечание
    * - |chatgpt| :ref:`ChatGPT, сайт <ai-chatgpt>`
      - Проверено
      -
    * - |chatgpt| :ref:`ChatGPT, приложение <ai-chatgpt>`
      - Проверено
      - Сервер нужно сначала добавить на сайте
    * - |claude| :ref:`Claude, сайт и приложения <ai-claude>`
      - Проверено
      -
    * - |claude-code| :ref:`Claude Code <ai-claude-code>`
      - Проверено
      -
    * - |opencode| :ref:`OpenCode CLI <ai-opencode-cli>`
      - Проверено
      -
    * - |opencode| :ref:`OpenCode Desktop <ai-opencode-desktop>`
      - Проверено
      -
    * - |perplexity| :ref:`Perplexity, сайт <ai-perplexity>`
      - Проверено
      -
    * - |alice| :ref:`Алиса AI <ai-alice>`
      - Проверено
      - Только в режиме «Действуй!»
    * - |codex| :ref:`Codex CLI <ai-codex>`
      - Проверено
      -
    * - |grok| :ref:`Grok Build <ai-grok-build>`
      - Проверено
      - Терминальная программа, не сайт grok.com
    * - |perplexity| :ref:`Perplexity, приложение <ai-perplexity>`
      - Вероятно работает
      - Сервер нужно сначала добавить на сайте
    * - |open-webui| :ref:`Open WebUI <ai-open-webui>`
      - Вероятно работает
      - Нужна версия 0.14.0 или новее и публичный адрес
    * - |vscode| :ref:`VS Code (Copilot Chat) <ai-vscode>`
      - Вероятно работает
      - Нужна версия 1.106 или новее
    * - |cursor| Cursor
      - Не работает
      - Не поддерживает CIMD (`обсуждение на форуме Cursor <https://forum.cursor.com/t/mcp-oauth-cimd-support-plans-and-timelines/148096>`__)
    * - |deepseek| DeepSeek, сайт
      - Не работает
      - Нельзя добавить свой MCP-сервер
    * - |deepseek| DeepSeek Harness
      - Не работает
      - Не поддерживает CIMD (`запрос разработчикам DeepSeek <https://github.com/deepseek-ai/deepseek-harness/discussions/16166>`__). В наших опытах сумел сам дописать себе поддержку
    * - |gemini| Gemini, сайт
      - Не работает
      - Не поддерживает CIMD
    * - |grok| Grok, сайт
      - Не работает
      - Просит слишком много разрешений (`задача <https://github.com/joinrpg/joinrpg-net/issues/6869>`__). Для терминала используйте :ref:`Grok Build <ai-grok-build>`
    * - |kimi| Kimi
      - Не работает
      - Kimi Code и Kimi Work не поддерживают CIMD (`запрос разработчикам Kimi <https://github.com/MoonshotAI/kimi-code/issues/5070>`__); на сайте нельзя добавить свой MCP-сервер
    * - |qwen| Qwen, сайт
      - Не работает
      - Нельзя добавить свой MCP-сервер
    * - |qwen| Qwen Code
      - Не работает
      - Не поддерживает CIMD
    * - |gigachat| ГигаЧат, сайт
      - Не работает
      - Нельзя добавить свой MCP-сервер

**Вероятно работает** — по документации или исходному коду всё должно получиться, но сами мы до конца не проверяли.

Если вы подключили программу, которой нет в списке, или что-то изменилось, напишите в `техподдержку <https://joinrpg.ru/support>`__.

Если вашей любимой модели нет в списке, не огорчайтесь. Скорее всего, её поддерживает :ref:`OpenCode <ai-opencode-desktop>`.

Как проходит подключение
------------------------

Названия кнопок в программах разные, порядок общий:

1. Добавьте в программу MCP-сервер с адресом ``https://joinrpg.ru/mcp``.
2. Программа откроет в браузере страницу входа. Войдите в свой аккаунт JoinRpg.
3. Откроется страница «запрашивает доступ». Проверьте, что в ней указана программа, которую вы сейчас подключаете, и посмотрите, какие данные она получит.
4. Отметьте проекты, к которым даёте доступ. В списке только активные проекты, где вы мастер. Если не отметить ничего, ассистент не увидит ни одного проекта.
5. Нажмите **Разрешить**.
6. Вернитесь к ассистенту и спросите: «Какие проекты доступны в joinrpg?» Он должен перечислить отмеченные проекты.

Подробные шаги для каждой программы — на странице :doc:`clients`.

.. attention:: Не разрешайте доступ, если вы не начинали подключение сами: например, если страница открылась по ссылке из письма или сообщения.

Если не хотите сразу давать доступ к настоящей игре, подключите :doc:`тестовую среду </project/testing>`: адрес сервера ``https://dev.joinrpg.ru/mcp``. На нем нужно завести отдельный пользовательский аккаунт, а для экспериментов создать новый проект.

.. _ai-disconnect:

Как отключить или изменить список проектов
------------------------------------------

Чтобы отключить ассистента, откройте страницу `Подключённые приложения <https://id.joinrpg.ru/oauth/applications>`__, найдите свою программу и нажмите **Отозвать доступ**. После этого сервер можно удалить и в настройках самой программы.

Чтобы изменить список проектов, отзовите доступ и подключите JoinRpg в программе заново. При подключении отметьте нужные проекты.

Ассистент всегда теряет доступ к проекту, когда вы перестаете быть в нём мастером.

.. Иконки программ для таблицы. PNG, а не SVG: страница собирается и в PDF.

.. |chatgpt| image:: icons/chatgpt.png
    :alt:
    :width: 20px
    :class: tool-icon no-scaled-link

.. |claude-code| image:: icons/claude-code.png
    :alt:
    :width: 20px
    :class: tool-icon no-scaled-link

.. |opencode| image:: icons/opencode.png
    :alt:
    :width: 20px
    :class: tool-icon no-scaled-link

.. |perplexity| image:: icons/perplexity.png
    :alt:
    :width: 20px
    :class: tool-icon no-scaled-link

.. |alice| image:: icons/alice.png
    :alt:
    :width: 20px
    :class: tool-icon no-scaled-link

.. |claude| image:: icons/claude.png
    :alt:
    :width: 20px
    :class: tool-icon no-scaled-link

.. |codex| image:: icons/codex.png
    :alt:
    :width: 20px
    :class: tool-icon no-scaled-link

.. |open-webui| image:: icons/open-webui.png
    :alt:
    :width: 20px
    :class: tool-icon no-scaled-link

.. |vscode| image:: icons/vscode.png
    :alt:
    :width: 20px
    :class: tool-icon no-scaled-link

.. |cursor| image:: icons/cursor.png
    :alt:
    :width: 20px
    :class: tool-icon no-scaled-link

.. |deepseek| image:: icons/deepseek.png
    :alt:
    :width: 20px
    :class: tool-icon no-scaled-link

.. |gemini| image:: icons/gemini.png
    :alt:
    :width: 20px
    :class: tool-icon no-scaled-link

.. |grok| image:: icons/grok.png
    :alt:
    :width: 20px
    :class: tool-icon no-scaled-link

.. |kimi| image:: icons/kimi.png
    :alt:
    :width: 20px
    :class: tool-icon no-scaled-link

.. |qwen| image:: icons/qwen.png
    :alt:
    :width: 20px
    :class: tool-icon no-scaled-link

.. |gigachat| image:: icons/gigachat.png
    :alt:
    :width: 20px
    :class: tool-icon no-scaled-link
