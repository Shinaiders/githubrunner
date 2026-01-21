#!/bin/bash
set -e

# Variáveis obrigatórias via ENV no docker run
: "${GITHUB_URL:?Informe GITHUB_URL}"
: "${GITHUB_TOKEN:?Informe GITHUB_TOKEN}"
: "${RUNNER_NAME:=docker-runner}"
: "${WORK:=_work}"

# Executa config e run como no seu script
./config.sh \
  --url "${GITHUB_URL}" \
  --token "${GITHUB_TOKEN}" \
  --name "${RUNNER_NAME}" \
  --work "${WORK}" \
  --unattended \
  --replace

exec ./run.sh
