# MalboroOs Playbook - Instrucciones Completas

## 📋 Descripción
Este es el **MalboroOs Playbook v25.10** - una versión personalizada basada en el proyecto original Revios, pero completamente rebrandeada para MalboroOs.

## 🚀 ¿Qué se cambió?

### Cambios realizados de Revios → MalboroOs:
- ✅ **Nombre del proyecto**: ReviOS → MalboroOs
- ✅ **Usuario/Publisher**: Revision → MalboroOs  
- ✅ **URLs**: revi.cc → malboroos.com
- ✅ **Repositorio**: meetrevision → malboroos
- ✅ **Tool**: Revision Tool → MalboroOs Tool
- ✅ **Configuraciones del sistema**: Todos los registros y configuraciones
- ✅ **Wallpapers**: Rutas de MeetRevision → MalboroOs
- ✅ **Temas**: revi.theme → malboroos.theme

## 📦 Generar archivo APPX para AME Wizard

### Método 1: Usando el script automatizado
```powershell
# Ejecutar en PowerShell (como Administrador)
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process
.\Generate-APPX.ps1
```

### Método 2: Manual (si no tienes Windows SDK)
1. **Descargar Windows SDK**: https://developer.microsoft.com/en-us/windows/downloads/windows-sdk/
2. **Instalar solo las herramientas de desarrollo**
3. **Ejecutar el script Generate-APPX.ps1**

### Resultado esperado:
- Se genera `MalboroOs-Playbook-25.10.appx` 
- Este archivo es compatible con AME Wizard

## 🔧 Manejo del Ejecutable en el Repositorio

### Para descargar el ejecutable desde tu repositorio:

#### Usando Git (recomendado):
```bash
# Clonar el repositorio completo
git clone https://github.com/tu-usuario/tu-repositorio-malboroos.git
cd tu-repositorio-malboroos
```

#### Usando GitHub CLI:
```bash
# Descargar release específico
gh release download v25.10 --repo tu-usuario/tu-repositorio-malboroos
```

#### Usando PowerShell (directo):
```powershell
# Descargar desde GitHub Releases
$url = "https://github.com/tu-usuario/tu-repositorio-malboroos/releases/latest/download/MalboroOs-Tool-Setup.exe"
Invoke-WebRequest -Uri $url -OutFile "MalboroOs-Tool-Setup.exe"
```

### Para subir el ejecutable al repositorio:

#### Método 1: GitHub Releases (recomendado)
```bash
# Crear un nuevo release
gh release create v25.10 \
    --title "MalboroOs v25.10" \
    --notes "MalboroOs Playbook versión 25.10" \
    MalboroOs-Tool-Setup.exe MalboroOs-Playbook-25.10.appx
```

#### Método 2: Git LFS (para archivos grandes)
```bash
# Instalar Git LFS
git lfs install

# Rastrear archivos ejecutables
git lfs track "*.exe"
git lfs track "*.appx"

# Commitear los cambios
git add .
git commit -m "Agregar MalboroOs executables"
git push origin main
```

## 🛠️ Configuración del Repositorio

### Estructura recomendada:
```
tu-repositorio-malboroos/
├── playbook.conf
├── Package.appxmanifest
├── Generate-APPX.ps1
├── Configuration/
├── Executables/
├── Images/
├── README.md
└── releases/
    ├── MalboroOs-Tool-Setup.exe
    └── MalboroOs-Playbook-25.10.appx
```

### URLs que necesitas actualizar en tu repositorio:
1. **MalboroOs Tool**: `https://github.com/malboroos/malboroos-tool/releases/latest/download/MalboroOsTool-Setup.exe`
2. **Website**: `https://malboroos.com`  
3. **Discord**: `https://discord.gg/malboroos`
4. **Playbook repo**: `https://github.com/malboroos/playbook`

## ⚠️ Importante - Próximos pasos:

### 1. Crear los repositorios necesarios:
- `https://github.com/malboroos/playbook` (este playbook)
- `https://github.com/malboroos/malboroos-tool` (la herramienta)

### 2. Subir el MalboroOs Tool:
- El archivo `MalboroOsTool-Setup.exe` debe estar disponible en el repositorio
- La URL debe coincidir con la configurada en `start.yml`

### 3. Verificar con AME Wizard:
1. Generar APPX: `.\Generate-APPX.ps1`
2. Abrir AME Wizard
3. Seleccionar "Install Playbook"
4. Cargar el archivo `MalboroOs-Playbook-25.10.appx`
5. Verificar que todo funciona correctamente

## 🎯 Verificación Final

Antes de usar en producción, verificar:
- [ ] Todos los archivos contienen "MalboroOs" en lugar de "Revios"
- [ ] Las URLs apuntan a tus repositorios
- [ ] El ejecutable MalboroOs Tool está disponible
- [ ] El archivo APPX se genera correctamente
- [ ] AME Wizard puede cargar el playbook
- [ ] Las configuraciones se aplican correctamente

## 🔗 Enlaces Útiles
- **AME Wizard**: https://ameliorated.info/
- **Windows SDK**: https://developer.microsoft.com/en-us/windows/downloads/windows-sdk/
- **Git LFS**: https://git-lfs.github.io/

---
**MalboroOs Playbook v25.10** - Optimizado para Windows 10/11