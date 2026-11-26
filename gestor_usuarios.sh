#!/bin/bash

# ========================================================
# Gestor Interactivo de Usuarios (ASIR)
# Descripción: Menú en Bash para administrar usuarios en Linux
# Nota: Debe ejecutarse con privilegios de root (sudo)
# ========================================================

# Comprobar si el usuario es root
if [ "$EUID" -ne 0 ]; then
  echo "[-] Error: Este script debe ejecutarse como root (usa sudo)."
  exit 1
fi

# Colores
VERDE="\e[32m"
ROJO="\e[31m"
AZUL="\e[34m"
AMARILLO="\e[33m"
FIN="\e[0m"

while true; do
    clear
    echo -e "${AZUL}=========================================${FIN}"
    echo -e "${AZUL}     GESTOR DE USUARIOS - SISTEMA LINUX  ${FIN}"
    echo -e "${AZUL}=========================================${FIN}"
    echo -e "1. Crear un nuevo usuario"
    echo -e "2. Eliminar un usuario existente"
    echo -e "3. Comprobar si un usuario existe"
    echo -e "4. Listar usuarios del sistema"
    echo -e "5. Salir"
    echo -e "${AZUL}=========================================${FIN}"
    read -p "Elige una opción [1-5]: " opcion

    case $opcion in
        1)
            echo -e "\n${AMARILLO}--- CREAR NUEVO USUARIO ---${FIN}"
            read -p "Introduce el nombre del nuevo usuario: " nuevo_usuario
            
            # Comprobar si ya existe
            if id "$nuevo_usuario" &>/dev/null; then
                echo -e "${ROJO}[!] El usuario '$nuevo_usuario' ya existe.${FIN}"
            else
                useradd -m -s /bin/bash "$nuevo_usuario"
                echo -e "${VERDE}[+] Usuario '$nuevo_usuario' creado con éxito.${FIN}"
                read -p "¿Quieres asignarle una contraseña ahora? (s/n): " poner_pass
                if [ "$poner_pass" = "s" ]; then
                    passwd "$nuevo_usuario"
                fi
            fi
            read -p "Pulsa [Enter] para continuar..."
            ;;
        2)
            echo -e "\n${AMARILLO}--- ELIMINAR USUARIO ---${FIN}"
            read -p "Introduce el nombre de usuario a eliminar: " borrar_usuario
            
            if id "$borrar_usuario" &>/dev/null; then
                read -p "¿Deseas borrar también su directorio personal y archivos? (s/n): " borrar_home
                if [ "$borrar_home" = "s" ]; then
                    userdel -r "$borrar_usuario"
                    echo -e "${VERDE}[+] Usuario '$borrar_usuario' y su directorio eliminados.${FIN}"
                else
                    userdel "$borrar_usuario"
                    echo -e "${VERDE}[+] Usuario '$borrar_usuario' eliminado (directorio conservado).${FIN}"
                fi
            else
                echo -e "${ROJO}[!] El usuario '$borrar_usuario' no existe en el sistema.${FIN}"
            fi
            read -p "Pulsa [Enter] para continuar..."
            ;;
        3)
            echo -e "\n${AMARILLO}--- COMPROBAR USUARIO ---${FIN}"
            read -p "Introduce el nombre de usuario a buscar: " buscar_usuario
            
            if id "$buscar_usuario" &>/dev/null; then
                echo -e "${VERDE}[+] El usuario '$buscar_usuario' SÍ existe en el sistema.${FIN}"
                finger "$buscar_usuario" 2>/dev/null || cat /etc/passwd | grep "$buscar_usuario"
            else
                echo -e "${ROJO}[!] El usuario '$buscar_usuario' NO existe.${FIN}"
            fi
            read -p "Pulsa [Enter] para continuar..."
            ;;
        4)
            echo -e "\n${AMARILLO}--- LISTADO DE USUARIOS (UID >= 1000) ---${FIN}"
            awk -F: '$3 >= 1000 && $3 < 65534 {print "Usuario: " $1 " | Shell: " $7}' /etc/passwd
            echo ""
            read -p "Pulsa [Enter] para continuar..."
            ;;
        5)
            echo -e "\n${AZUL}Saliendo del gestor de usuarios. ¡Hasta pronto!${FIN}"
            exit 0
            ;;
        *)
            echo -e "\n${ROJO}[!] Opción no válida. Elige un número del 1 al 5.${FIN}"
            sleep 1.5
            ;;
    esac
done
