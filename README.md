# Infraestrutura com VPN, Nextcloud e Monitoramento

Este projeto apresenta a implantação de uma infraestrutura de serviços utilizando **VPN**, **Docker**, **Nextcloud**, **MariaDB** e **Grafana**, com foco em segurança, disponibilidade e monitoramento.

O ambiente foi implementado como parte das entregas acadêmicas da disciplina de Redes de Computadores.

---

## 🎯 Objetivo

- Disponibilizar serviços internos acessíveis apenas via VPN
- Garantir isolamento de rede e segurança
- Implantar serviços em containers Docker
- Monitorar a infraestrutura
- Validar desempenho, disponibilidade e conectividade

---

## 🧱 Arquitetura

A arquitetura contempla:
- Cliente VPN
- Servidor Ubuntu
- OpenVPN
- DNS interno (Bind9)
- Docker
- Containers:
  - Nextcloud
  - MariaDB
  - Grafana

📐 **Diagrama da topologia:**
![Topologia da Infraestrutura](./diagrams/topologia%20infra%20servicos%20de%20redes.drawio(1).svg)
---

## 🛠 Tecnologias Utilizadas

- Ubuntu Server
- OpenVPN
- Docker e Docker Compose
- Nextcloud
- MariaDB
- Grafana
- Bind9
- iptables

---

## 🚀 Como reproduzir o ambiente

1. Configurar o servidor VPN (`/vpn`)
2. Configurar o DNS interno (`/dns`)
3. Subir os containers Docker (`/docker`)
4. Validar acesso via VPN
5. Executar testes descritos em `/docs/testes.md`

---

## 📊 Evidências

Prints de funcionamento encontram-se em `/screenshots`.

---

## 👨‍💻 Autor

Projeto desenvolvido por **Alfredo Borges**.

