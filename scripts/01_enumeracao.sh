#!/bin/bash
# =============================================================
# 01 - Reconhecimento e enumeração de serviços com Nmap
# Uso: ./01_enumeracao.sh [IP_DO_ALVO]
# =============================================================

ALVO="${1:-192.168.56.100}"

echo "[*] Escaneando portas relevantes (21, 22, 80, 139, 445) em $ALVO..."
nmap -sV -p 21,22,80,139,445 "$ALVO"
