# VPN – Geração de Arquivo .ovpn

Este diretório contém o script responsável por gerar automaticamente arquivos de configuração `.ovpn` para clientes VPN.

## Requisitos
- OpenVPN instalado
- Easy-RSA configurado em `/etc/openvpn/easy-rsa`
- Servidor OpenVPN já funcional

## Como usar

1. Torne o script executável:
```bash
chmod +x create-client-ovpn.sh

