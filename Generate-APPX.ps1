# Script para generar archivo APPX para MalboroOs Playbook
# Para verificación con AME Wizard

param(
    [string]$OutputPath = "MalboroOs-Playbook-25.10.appx"
)

Write-Host "Generando archivo APPX para MalboroOs Playbook..." -ForegroundColor Green

# Crear directorio temporal para el paquete
$tempDir = Join-Path $env:TEMP "MalboroOsPlaybook"
if (Test-Path $tempDir) {
    Remove-Item $tempDir -Recurse -Force
}
New-Item -ItemType Directory -Path $tempDir -Force | Out-Null

# Copiar archivos necesarios
Write-Host "Copiando archivos..." -ForegroundColor Yellow

# Archivos principales
Copy-Item "playbook.conf" -Destination $tempDir
Copy-Item "playbook.png" -Destination $tempDir -ErrorAction SilentlyContinue
Copy-Item "Package.appxmanifest" -Destination $tempDir

# Copiar directorios
Copy-Item "Configuration" -Destination $tempDir -Recurse
Copy-Item "Executables" -Destination $tempDir -Recurse
Copy-Item "Images" -Destination $tempDir -Recurse -ErrorAction SilentlyContinue

# Verificar que makeappx existe
$makeappx = "${env:ProgramFiles(x86)}\Windows Kits\10\bin\10.0.22621.0\x64\makeappx.exe"
if (-not (Test-Path $makeappx)) {
    # Buscar makeappx en diferentes ubicaciones
    $makeappxPaths = @(
        "${env:ProgramFiles(x86)}\Windows Kits\10\bin\*\x64\makeappx.exe",
        "${env:ProgramFiles}\Windows Kits\10\bin\*\x64\makeappx.exe"
    )
    
    foreach ($path in $makeappxPaths) {
        $found = Get-ChildItem $path -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($found) {
            $makeappx = $found.FullName
            break
        }
    }
}

if (-not (Test-Path $makeappx)) {
    Write-Error "No se encontró makeappx.exe. Instale Windows SDK."
    Write-Host "Descarga Windows SDK desde: https://developer.microsoft.com/en-us/windows/downloads/windows-sdk/" -ForegroundColor Cyan
    exit 1
}

Write-Host "Usando makeappx: $makeappx" -ForegroundColor Cyan

# Crear el archivo APPX
Write-Host "Creando archivo APPX..." -ForegroundColor Yellow
$outputAppx = Join-Path (Get-Location) $OutputPath

try {
    & $makeappx pack /d $tempDir /p $outputAppx /o
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "Archivo APPX creado exitosamente: $outputAppx" -ForegroundColor Green
        Write-Host "Tamaño: $([math]::Round((Get-Item $outputAppx).Length / 1MB, 2)) MB" -ForegroundColor Green
    } else {
        throw "makeappx falló con código de salida $LASTEXITCODE"
    }
} catch {
    Write-Error "Error al crear APPX: $_"
    exit 1
} finally {
    # Limpiar directorio temporal
    Remove-Item $tempDir -Recurse -Force -ErrorAction SilentlyContinue
}

Write-Host "`nInstrucciones para AME Wizard:" -ForegroundColor Magenta
Write-Host "1. Abre AME Wizard" -ForegroundColor White
Write-Host "2. Selecciona 'Install Playbook'" -ForegroundColor White
Write-Host "3. Selecciona el archivo: $outputAppx" -ForegroundColor White
Write-Host "4. Sigue las instrucciones del wizard" -ForegroundColor White