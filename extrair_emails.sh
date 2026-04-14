#!/bin/bash

extrair_emails() {
	arquivo=$1
	grep -E '[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-z]{2,}' "$arquivo"
}

extrair_emails "$1"
