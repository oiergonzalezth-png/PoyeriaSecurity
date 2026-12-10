# PoyeriaSecurity

Herramienta de Windows para vigilar tus archivos y proteger tus datos: monitor de carpetas y discos que avisa de lo peligroso (ransomware, ejecutables disfrazados, programas que se añaden al inicio...), cifrado de archivos y texto con contraseña, generador de contraseñas, gestor de contraseñas con códigos 2FA y notas cifradas.

## Instalar con un comando

Abre **PowerShell** (menú Inicio, escribe `PowerShell`) y pega esto:

```powershell
irm https://raw.githubusercontent.com/oiergonzalezth-png/PoyeriaSecurity/main/install.ps1 | iex
```

Descarga la última versión, comprueba que el archivo no está dañado y abre el instalador.

## Instalar a mano

Ve a [**Releases**](../../releases/latest), descarga `PoyeriaSecurity-Setup.exe` y ábrelo.

- Requiere Windows 10 u 11 de 64 bits. Se instala solo para tu usuario, sin permisos de administrador.
- El instalador no está firmado digitalmente, así que Windows SmartScreen puede avisar al abrirlo.

## Actualizaciones

PoyeriaSecurity avisa cuando hay una versión nueva y se actualiza desde este repositorio, comprobando antes la huella SHA-256 del instalador. Se puede desactivar o programar en **Ajustes > Actualizaciones**.
