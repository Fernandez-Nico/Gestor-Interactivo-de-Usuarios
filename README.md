# Gestor-Interactivo-de-Usuarios
Script interactivo en Bash diseñado para la automatización y administración eficiente de usuarios en sistemas operativos Linux.

## 🚀 Funcionalidades principales
- **Creación de usuarios:** Alta automatizada de nuevos usuarios con creación de directorio personal (`-m`) y opción de configurar contraseña en el acto.
- **Eliminación segura:** Opción para borrar usuarios conservando o purgando por completo su directorio personal (`userdel -r`).
- **Comprobación de existencia:** Búsqueda rápida de cuentas en el sistema.
- **Listado filtrado:** Muestra un listado limpio de los usuarios del sistema utilizando comandos avanzados de filtrado de texto (`awk`, `/etc/passwd`).

## 🛠️ Requisitos y Ejecución
Este script requiere privilegios de superusuario (`root`) para interactuar con los comandos nativos de gestión de usuarios en Linux.

### 1. Dar permisos de ejecución:

```Bash
chmod +x gestor_usuarios.sh
```

### 2. Ejecutarlo con permisos de administrador:

```Bash
sudo ./gestor_usuarios.sh
```
