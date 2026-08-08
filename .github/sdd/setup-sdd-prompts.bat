@echo off
setlocal enabledelayedexpansion

rem Caminho base do VS Code prompts
set "TARGET=%APPDATA%\Code\User\prompts"

rem Diretorio base onde o script está sendo executado
set "BASEDIR=%~dp0"

echo [SDD prompt installer]

echo Destino: %TARGET%
echo Procurando arquivos *.prompt.md em %BASEDIR% (recursivo)

set "FOUND=0"

if not exist "%TARGET%" (
  mkdir "%TARGET%" 2>nul
  if errorlevel 1 (
    echo ERRO: nao foi possivel criar %TARGET%
    pause
    exit /b 1
  )
)

powershell -NoProfile -Command "try { $files = Get-ChildItem -Path '%BASEDIR%' -Filter '*.prompt.md' -Recurse -ErrorAction Stop; if ($files.Count -eq 0) { exit 2 }; foreach ($f in $files) { $dest = Join-Path '%TARGET%' $f.Name; if (Test-Path $dest) { Write-Host 'Sobrescrevendo' $f.FullName '->' $dest } else { Write-Host 'Copiando' $f.FullName '->' $dest }; Copy-Item -Path $f.FullName -Destination '%TARGET%' -Force -ErrorAction Stop }; exit 0 } catch { exit 1 }"

if errorlevel 1 (
  if errorlevel 2 (
    echo ERRO: nenhum arquivo *.prompt.md encontrado em %BASEDIR% ou subpastas
  ) else (
    echo ERRO: falha ao copiar prompts para %TARGET%
  )
  pause
  exit /b 1
)

echo OK: prompts copiados.
echo Abra o VS Code e recarregue a janela com "Developer: Reload Window"
echo Se necessario, instale GitHub Copilot/Chat e digite / para ver os comandos.
pause