# killport

Herramienta de línea de comandos ligera y rápida para liberar puertos ocupados en Linux y macOS. Identifica de forma automática los identificadores de proceso (PIDs) que escuchan en un puerto TCP/UDP y los termina.

Diseñado tanto para uso diario de desarrolladores humanos como para agentes y automatizaciones CLI.

---

## 🚀 Características

- **Rápido y directo**: un solo comando para liberar puertos bloqueados (ej. `3000`, `8080`, `5432`).
- **Resiliente**: envía inicialmente `SIGTERM` (`-15`) y, si el proceso no responde, escala automáticamente a `SIGKILL` (`-9`).
- **Soporte de flags**: opción de forzar cierre inmediato (`--force`) o enviar señales personalizadas (`--signal`).
- **Ideal para agentes de IA / CI/CD**: códigos de salida deterministas (`0` en éxito o si el puerto ya estaba libre, `1` en error de argumentos).
- **Manejo de permisos**: invoca `sudo` automáticamente sólo cuando es necesario para consultar y terminar procesos privilegiados.

---

## 📋 Requisitos

- Sistema operativo: **Linux** o **macOS**.
- Herramientas requeridas (usualmente preinstaladas en la mayoría de distros):
  - `bash`
  - `lsof`
  - `kill`

---

## 📦 Instalación

### Opción 1: Mediante el script instalador
Clona o ingresa a este repositorio y ejecuta:

```bash
chmod +x install.sh
./install.sh
```

Esto copiará el binario a `/usr/local/bin/killport` con los permisos adecuados.

### Opción 2: Enlace simbólico (modo desarrollo)
Si quieres que los cambios que hagas en este repositorio se reflejen de inmediato en tu comando global:

```bash
sudo ln -sf "$(pwd)/killport" /usr/local/bin/killport
```

### Desinstalación
Si deseas eliminar el comando global:

```bash
./uninstall.sh
```

---

## 🛠️ Uso

### Sintaxis básica
```bash
killport <puerto> [opciones]
```

### Ejemplos comunes
```bash
# Liberar el puerto 3000 (típico de React, Next.js, Node)
killport 3000

# Liberar el puerto 8080 forzando cierre inmediato (SIGKILL)
killport 8080 --force

# Liberar enviando una señal específica
killport 5432 -s 9

# Ver la ayuda
killport --help
```

---

## 🤖 Guía para Agentes de IA y Scripts Automatizados

Si estás desarrollando o integrando un agente de IA / script de automatización:

1. **Uso directo sin instalación global**:
   ```bash
   ./killport 3000
   ```
2. **Códigos de salida (Exit Codes)**:
   - `0`: Éxito total. O bien los procesos fueron terminados o bien el puerto ya estaba libre (idempotente).
   - `1`: Error de validación (argumento no numérico, puerto fuera de rango 1-65535 o falta de argumentos).
3. **Salida predecible**:
   - `No hay ningún proceso escuchando en el puerto <puerto>.` -> El puerto está libre, no se requirió acción.
   - `Matando proceso(s) en el puerto <puerto>: <PIDs>` -> Procesos encontrados y señal enviada.
   - `Proceso(s) terminado(s).` -> Conclusión satisfactoria.

---

## 💡 Alternativas nativas (referencia)

Si estás en un entorno restringido donde no puedes instalar scripts:

- Con `fuser`:
  ```bash
  sudo fuser -k 3000/tcp
  ```
- Con `lsof` + `kill`:
  ```bash
  sudo kill -9 $(sudo lsof -t -i:3000)
  ```
