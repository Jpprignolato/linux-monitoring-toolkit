#!/usr/bin/env bash

BASE_DIR="$(cd "$(dirname "$0")/.." && pwd)"
LOG_DIR="$BASE_DIR/logs"
LOG_FILE="$LOG_DIR/monitor.log"

DISK_ALERT_LIMIT=80
CPU_ALERT_LIMIT=80

EMAIL_ENABLED=false
ALERT_EMAIL=""

SERVICES=("cron" "sshd")

mkdir -p "$LOG_DIR"


log_message() {
    local message="$1"
    echo "$message" | tee -a "$LOG_FILE"
}

log_header() {
    log_message "============================="
    log_message "MONITORAMENTO DO SISTEMA - $(date)"
    log_message "============================="
    log_message ""
}


check_top_processes() {
    log_message "Top 5 processos por uso de CPU:"
    ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6 | tee -a "$LOG_FILE"
    log_message ""

    log_message "Top 5 processos por uso de memória:"
    ps -eo pid,comm,%cpu,%mem --sort=-%mem | head -n 6 | tee -a "$LOG_FILE"
    log_message ""
}


send_email_alert() {
    local subject="$1"
    local body="$2"

    if [ "$EMAIL_ENABLED" = true ]; then
        echo "$body" | mail -s "$subject" "$ALERT_EMAIL"
    fi
}

check_cpu() {
    log_message "Uso de CPU:"

    CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')
    CPU_USAGE_INT=${CPU_USAGE%.*}

    log_message "CPU atual: ${CPU_USAGE_INT}%"

    if [[ "$CPU_USAGE_INT" =~ ^[0-9]+$ ]] && [ "$CPU_USAGE_INT" -ge "$CPU_ALERT_LIMIT" ]; then
        ALERT_MSG="ALERTA: CPU acima do limite. Uso atual: ${CPU_USAGE_INT}%"
        log_message "$ALERT_MSG"
        send_email_alert "Alerta de CPU" "$ALERT_MSG"
    else
        log_message "OK: CPU abaixo do limite de ${CPU_ALERT_LIMIT}%."
    fi

    log_message ""
}

check_memory() {
    log_message "Memória RAM:"
    free -h | tee -a "$LOG_FILE"
    log_message ""
}

check_disk() {
    log_message "Espaço em disco:"
    df -h | tee -a "$LOG_FILE"
    log_message ""
    log_message "Verificando uso de disco acima de ${DISK_ALERT_LIMIT}%..."

    local found=0

    while read -r usage mountpoint
    do
        usage_num=$(echo "$usage" | tr -d '%')

        if [[ -n "$usage_num" && "$usage_num" =~ ^[0-9]+$ ]]; then
            if [ "$usage_num" -ge "$DISK_ALERT_LIMIT" ]; then
                ALERT_MSG="ALERTA: A partição $mountpoint está com uso em ${usage_num}%"
                log_message "$ALERT_MSG"
                send_email_alert "Alerta de Disco" "$ALERT_MSG"
                found=1
            fi
        fi
    done < <(df -h --output=pcent,target | tail -n +2)

    if [ "$found" -eq 0 ]; then
        log_message "OK: Nenhuma partição acima de ${DISK_ALERT_LIMIT}%."
    fi

    log_message ""
}

check_services() {
    log_message "Verificando serviços..."

    for service in "${SERVICES[@]}"
    do
        status=$(systemctl is-active "$service" 2>/dev/null)

        if [ "$status" = "active" ]; then
            log_message "OK: Serviço $service está ativo."
        else
            ALERT_MSG="ALERTA: Serviço $service está com status '$status'."
            log_message "$ALERT_MSG"
        fi
    done

    log_message ""
}

main() {
    log_header
    check_cpu
    check_memory
    check_disk
    check_services
    check_top_processes
}

main
