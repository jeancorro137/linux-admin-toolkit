
#!/bin/bash

# ==========================================
# Linux HealthCheck
# Version: 1.0
# ==========================================


# Funcion encabezado

encabezado(){
echo "================================"
echo "       LINUX HEALTH CHECK       "
echo "================================"
echo "Autor: Jean Paul CT - Version: 1.0"
}


# Funcion Ram Memory

check_memory(){
    total_ram=$(free | grep Mem | awk '{print $2}')
    used_ram=$(free | grep Mem | awk '{print $3}')
    ram_percent=$((used_ram*100/total_ram))
    echo
    echo "Ram utilizada: $ram_percent%"
    if [ "$ram_percent" -gt 80 ]; then
        echo "|__ADVERTENCIA: Uso de Ram ALTO"
    else
        echo "|__Ram: NORMAL"
    fi
}

#Funcion disk

check_disk(){
    disk_percent=$(df -h / | tail -1 | awk '{print $5}' | tr -d '%')
    echo
    echo "Disco utilizado: $disk_percent%"
    if [ "$disk_percent" -gt 80 ]; then
        echo "|__ADVERTENCIA: Uso de Disco ALTO"
    else
        echo "|__Disco: NORMAL"
    fi

}

# Funcion Uptime
check_uptime_user(){
    echo
uptime=$(uptime -p | sed 's/^up //')
    echo "Tiempo activo: $uptime"
    echo "|__Usuario: $(whoami)"
}

# Funcion CPU

check_cpu_process(){
    echo
    cpu_usage=$(ps aux --sort=-%cpu | head -2 | tail -1 | awk '{print $3}')
    cpu_name_process=$(ps aux --sort=-%cpu | head -2 | tail -1 | awk '{print $11}')
    echo "Nombre de proceso principal: $cpu_name_process"
    echo "|__CPU utilizada por el proceso: $cpu_usage%"

}


# Cpu Uso general

check_cpu_global(){
    echo
    idle_cpu=$(top -bn1 | grep "%Cpu" | awk '{print $8}')
    idle_cpu_int=$(echo "$idle_cpu" | cut -d ',' -f1)
    cpu_used=$((100 - idle_cpu_int))
   
    echo "Cpu total utilizada: $cpu_used%"
    if [ "$cpu_used" -lt 60  ]; then
        echo "|__CPU: NORMAL"
    elif [ "$cpu_used" -lt 80  ]; then
        echo "|__CPU: ELEVADO"
    else
        echo "|__CPU: CRITICO"
    fi
}


# ==========================================
# Main
# ==========================================

encabezado
check_memory
check_disk
check_cpu_process
check_cpu_global
check_uptime_user
