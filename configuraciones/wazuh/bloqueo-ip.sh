#!/bin/bash
# Script de Respuesta Activa (Active Response) - Reto 5
# Incluye validación contra lista de IOC y envío de alertas

LOG_JSON=$1
ACTION=$2
ATTACKER_IP=$(echo "$LOG_JSON" | jq -r '.srcip')
FILE_HASH=$(echo "$LOG_JSON" | jq -r '.data.virustotal.positives') # Si viene de VirusTotal

# Ruta de la lista local de IOC
IOC_LIST="/var/ossec/etc/lists/lista_ioc.csv"

if [ -z "$ATTACKER_IP" ] || [ "$ATTACKER_IP" == "null" ]; then
    exit 1;
fi

if [ "$ACTION" == "add" ]; then
    # 1. Verificar si la IP ya está en la lista de IOC local
    if grep -q "$ATTACKER_IP" "$IOC_LIST"; then
        echo "IP $ATTACKER_IP ya estaba en la lista de IOC. Bloqueando..." >> /var/ossec/logs/active-responses.log
    else
        # Si no está, la agregamos a la lista negra
        echo "ip,$ATTACKER_IP,IP bloqueada por Wazuh (Dinámica),Alta" >> "$IOC_LIST"
    fi

    # 2. Bloquear en el Firewall local (UBU-SOC)
    iptables -I INPUT -s $ATTACKER_IP -j DROP
    
    # 3. Enviar notificación al Webhook (Discord/Telegram)
    WEBHOOK_URL="https://discord.com/api/webhooks/TU_WEBHOOK"
    MENSAJE=" ALERTA - Hotel Casa Bahía\nIP Bloqueada: $ATTACKER_IP\nResultado VirusTotal: $FILE_HASH detecciones"
    
    curl -s -H "Content-Type: application/json" -X POST -d "{\"content\":\"$MENSAJE\"}" $WEBHOOK_URL > /dev/null
    
    echo "$(date) - IP $ATTACKER_IP bloqueada. VirusTotal detectó $FILE_HASH amenazas." >> /var/ossec/logs/active-responses.log

elif [ "$ACTION" == "delete" ]; then
    iptables -D INPUT -s $ATTACKER_IP -j DROP
    echo "$(date) - IP $ATTACKER_IP desbloqueada." >> /var/ossec/logs/active-responses.log
fi
