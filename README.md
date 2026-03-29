# 🖥️ Linux Monitoring Toolkit

Projeto desenvolvido em Bash para monitoramento de sistemas Linux, com coleta de métricas, verificação de serviços, geração de logs e automação de execução via cron.

---

## 📌 Objetivo

Simular rotinas reais de um ambiente de infraestrutura, automatizando tarefas de monitoramento e diagnóstico de servidores Linux.

---

## ⚙️ Funcionalidades

- 📊 Monitoramento de CPU
- 🧠 Monitoramento de memória RAM
- 💾 Monitoramento de uso de disco
- 🚨 Alerta para partições acima de 80%
- 🔧 Verificação de status de serviços (ex: SSH, cron)
- 📈 Listagem dos processos com maior consumo de CPU e memória
- 📝 Geração de logs automatizados
- ⏱️ Execução automática via cron

---

## 🧰 Tecnologias utilizadas

- Bash Script
- Linux
- Cron
- systemctl
- ps, df, free, uptime, top

---

## 📁 Estrutura do projeto
├── scripts/
│ └── monitor.sh
├── logs/
├── README.md
└── .gitignore



---

## 🚀 Como executar o projeto

### 1. Clonar o repositório

```bash
git clone https://github.com/seu-usuario/linux-monitoring-toolkit.git
cd linux-monitoring-toolkit

### 2. Dar permissão ao Script
chmod +x scripts/monitor.sh

### 3. Executar manualmente.
./scripts/monitor.sh

### - Automação com Cron
Para executar automaticamente a cada 5 minutos:
crontab -e

### Adicione -
*/5 * * * * /caminho/do/projeto/scripts/monitor.sh >> /caminho/do/projeto/logs/cron.log 2>&1


------ Logs ------
#Os logs são gerados automaticamente em:
logs/monitor.log


#E logs de execução do cron:
logs/cron.log






## Exemplo de saída ##
MONITORAMENTO DO SISTEMA - 2026-03-29

Uso de CPU:
CPU atual: 32%

OK: Nenhuma partição acima de 80%.

OK: Serviço ssh está ativo.

Top 5 processos por uso de CPU:
PID   COMMAND   %CPU   %MEM
...



#Aprendizado
Durante o desenvolvimento deste projeto foram aplicados conceitos como:

Automação de tarefas em Linux
Manipulação de processos e recursos do sistema
Uso de pipes, variáveis e condicionais em Bash
Monitoramento básico de infraestrutura
Agendamento de tarefas com cron
Organização de scripts em funções


#Próximas melhorias
Próximas melhorias
Envio de alertas por e-mail ou webhook
Integração com ferramentas de monitoramento - Grafana
Containerização com Docker
Dashboard para visualização dos dados


#Autor - José Pedro Alves - Recife - PE
