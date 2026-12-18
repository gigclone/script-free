#!/bin/bash
# menu - KAMPRET DASAR (minimal)
while true; do
    clear
    DOMAIN=$(cat /etc/gratis/domain 2>/dev/null)
    NS=$(cat /etc/gratis/slowdns/ns-domain 2>/dev/null)
    echo "=========================================="
    echo "           KAMPRET DASAR"
    echo "=========================================="
    echo "Domain : ${DOMAIN:-}"
    [ -n "$NS" ] && echo "NS     : $NS"
    echo "------------------------------------------"
    echo " 1. SSH"
    echo " 2. VMess"
    echo " 3. VLESS"
    echo " 4. Trojan"
    echo " 5. Shadowsocks"
    echo " 6. SlowDNS"
    echo " 7. Restart Service"
    echo " 8. Info Akun"
    echo " 0. Keluar"
    echo "------------------------------------------"
    read -rp "Pilih [0-8]: " opt
    case "$opt" in
        1) menu-ssh ;; 2) menu-vmess ;; 3) menu-vless ;;
        4) menu-trojan ;; 5) menu-ss ;; 6) menu-slowdns ;;
        7) restart-service ;; 8) info-akun ;; 0) exit 0 ;;
        *) echo "Pilihan tidak dikenal." ;;
    esac
    echo; read -rp "Tekan Enter untuk kembali..." _
done
