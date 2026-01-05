# Problemas Encontrados e Soluções

## MariaDB reiniciando
- Causa: consumo de memória
- Solução: downgrade para MariaDB 10.5

## Nextcloud erro 500
- Causa: falha de resolução DNS interna
- Solução: ajuste no docker-compose e variáveis de ambiente

## Acesso externo bloqueado
- Causa: regras de firewall
- Solução: ajustes no iptables permitindo tun0

