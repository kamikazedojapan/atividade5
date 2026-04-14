#!/bin/bash

analisa_log() {
	grep "ERROR" /var/log/syslog >~/erros_.txt
	echo "Arquivo de erros gerado em ~/erros_.txt"
}

analisa_log
