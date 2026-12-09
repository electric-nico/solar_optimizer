ARG DEVCONTAINER_BASE_IMAGE=solar-optimizer-devcontainer-base
FROM ${DEVCONTAINER_BASE_IMAGE}

USER root
WORKDIR /tmp/linux-requirements
COPY requirements_dev.txt requirements_test.txt ./
RUN python -m pip install --no-cache-dir -r requirements_test.txt

USER vscode
WORKDIR /workspace
