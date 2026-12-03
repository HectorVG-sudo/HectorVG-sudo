@echo off
title IA portatil
cd /d "%~dp0"
set "MODELO="
for %%f in (modelos\*.gguf) do if not defined MODELO set "MODELO=%%f"
if not defined MODELO (
  echo No hay ningun modelo .gguf en la carpeta "modelos".
  pause
  exit /b
)
echo Cargando %MODELO% ... (tarda unos segundos)
echo Cuando termine se abrira el navegador. Para cerrar la IA, cierra esta ventana.
koboldcpp_nocuda.exe --model "%MODELO%" --contextsize 8192 --threads 6 --launch
pause
