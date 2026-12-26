# Окружение для локальной сборки документации, см. README.md.
# Версия Python должна совпадать с .python-version и .readthedocs.yaml
FROM python:3.13

ENV PIP_ROOT_USER_ACTION=ignore \
    PIP_DISABLE_PIP_VERSION_CHECK=1

COPY docs/requirements.txt /tmp/requirements.txt
RUN pip install --no-cache-dir -r /tmp/requirements.txt

WORKDIR /docs
