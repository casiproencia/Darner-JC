@echo off
setlocal EnableExtensions DisableDelayedExpansion
set "DARNER_GAME_DIR=D:\GTA VI v1.0.2.1"
set "DARNER_CACHE_DIR=C:\Darner-JC-Cache\@VARIANT@"
set "DARNER_STREAMLINE_DIR=%~dp0nvidia-sdk\Streamline\bin\x64"
set "DARNER_FIDELITYFX_DIR=%~dp0amd-sdk\FidelityFX\bin"
set "DARNER_DLSS=1"
set "DARNER_DLSS_MODE=quality"
set "DARNER_FSR_FRAMEGEN=1"
set "DARNER_FRAMEGEN_X=0"
set "DARNER_FRAMEGEN=0"
set "DARNER_BVH_BUILDER=0"
set "DARNER_HW_RT=0"
set "DARNER_MENU_FRAMEGEN=0"
set "DARNER_MENU_RT=off"
if not exist "%DARNER_GAME_DIR%\game_scarlett_master.exe" (
  echo Game executable not found: "%DARNER_GAME_DIR%\game_scarlett_master.exe"
  exit /b 2
)
if not exist "%DARNER_STREAMLINE_DIR%\sl.interposer.dll" (
  echo Downloading NVIDIA DLSS dependencies directly from NVIDIA...
  powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\get-nvidia-sdks.ps1"
  if errorlevel 1 exit /b 1
)
if not exist "%DARNER_FIDELITYFX_DIR%\amd_fidelityfx_framegeneration_dx12.dll" (
  echo Downloading AMD FSR dependencies directly from AMD...
  powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\get-amd-fsr.ps1"
  if errorlevel 1 exit /b 1
)
if not exist "%DARNER_CACHE_DIR%" mkdir "%DARNER_CACHE_DIR%"
"%~dp0darner.exe" run "%DARNER_GAME_DIR%\game_scarlett_master.exe" --console series-s --execute
exit /b %errorlevel%
