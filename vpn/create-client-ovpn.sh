#!/bin/bash

# ===============================
# Script para gerar arquivo .ovpn
# ===============================

CLIENT_NAME=$1

if [ -z "$CLIENT_NAME" ]; then
  echo "Uso: $0 <nome-do-cliente>"
  exit 1
fi

EASYRSA_DIR="/etc/openvpn/easy-rsa"
OUTPUT_DIR="/etc/openvpn/clients"
SERVER_IP="SEU_IP_PUBLICO_OU_DNS"
PORT="1194"
PROTO="udp"

mkdir -p $OUTPUT_DIR

cd $EASYRSA_DIR || exit 1

# Gera certificado do cliente
./easyrsa gen-req $CLIENT_NAME nopass
./easyrsa sign-req client $CLIENT_NAME

# Monta o arquivo .ovpn
cat > $OUTPUT_DIR/$CLIENT_NAME.ovpn <<EOF
client
dev tun
proto $PROTO
remote $SERVER_IP $PORT
resolv-retry infinite
nobind
persist-key
persist-tun
remote-cert-tls server
auth SHA256
cipher AES-256-GCM
verb 3

<ca>
$(cat $EASYRSA_DIR/pki/ca.crt)
</ca>

<cert>
$(sed -ne '/BEGIN CERTIFICATE/,/END CERTIFICATE/p' $EASYRSA_DIR/pki/issued/$CLIENT_NAME.crt)
</cert>

<key>
$(cat $EASYRSA_DIR/pki/private/$CLIENT_NAME.key)
</key>

<tls-crypt>
$(cat /etc/openvpn/tls-crypt.key)
</tls-crypt>
EOF

echo "✔ Arquivo gerado com sucesso:"
echo "$OUTPUT_DIR/$CLIENT_NAME.ovpn"

