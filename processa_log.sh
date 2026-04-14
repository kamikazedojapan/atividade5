#!/bin/bash

LOG="/var/log/syslog"
TEMP_IPS="/tmp/ips_extraidos.txt"
RELATORIO="/tmp/relatorio_ips.txt"

# função para extrair IPs usando regex
extrair_ips() {
	grep -Eo '([0-9]{1,3}\.){3}[0-9]{1,3}' "$LOG" > "$TEMP_IPS"
}

# Função para gerar relatório final
gerar_relatorio() {
	cat "$TEMP_IPS" > "$RELATORIO"
}

# Execução
extrair_ips
gerar_relatorio

echo "Relatorio gerado em $RELATORIO"
