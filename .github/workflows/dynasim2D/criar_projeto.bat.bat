```bat
@echo off
chcp 65001 >nul
echo Criando estrutura de pastas do DynaSim 2D...

mkdir "www" 2>nul
mkdir ".github\workflows" 2>nul

:: 1. Criar package.json
(
echo {
echo   "name": "dynasim-2d",
echo   "version": "1.0.0",
echo   "description": "Simulador 2D de Cartas Dinamometricas",
echo   "scripts": {
echo     "build": "echo 'Ready'"
echo   },
echo   "dependencies": {
echo     "@capacitor/core": "^6.1.2",
echo     "@capacitor/android": "^6.1.2"
echo   },
echo   "devDependencies": {
echo     "@capacitor/cli": "^6.1.2"
echo   }
echo }
) > "package.json"

:: 2. Criar capacitor.config.json
(
echo {
echo   "appId": "com.dynasim.cartas2d",
echo   "appName": "DynaSim 2D",
echo   "webDir": "www",
echo   "bundledWebRuntime": false,
echo   "android": {
echo     "backgroundColor": "#070d17"
echo   }
echo }
) > "capacitor.config.json"

:: 3. Criar .github\workflows\build-apk.yml
(
echo name: Compilar APK e AAB Android
echo.
echo on:
echo   push:
echo     branches: [ main, master ]
echo   workflow_dispatch:
echo.
echo jobs:
echo   build:
echo     runs-on: ubuntu-latest
echo.
echo     steps:
echo       - name: Baixar codigo do repositorio
echo         uses: actions/checkout@v4
echo.
echo       - name: Configurar Node.js
echo         uses: actions/setup-node@v4
echo         with:
echo           node-version: 20
echo.
echo       - name: Configurar Java JDK 17
echo         uses: actions/setup-java@v4
echo         with:
echo           distribution: 'temurin'
echo           java-version: '17'
echo.
echo       - name: Instalar Capacitor e gerar projeto Android
echo         run: |
echo           npm install
echo           npx cap add android
echo           npx cap sync android
echo.
echo       - name: Compilar APK e AAB
echo         run: |
echo           cd android
echo           chmod +x gradlew
echo           ./gradlew assembleDebug bundleRelease
echo.
echo       - name: Disponibilizar APK para Download
echo         uses: actions/upload-artifact@v4
echo         with:
echo           name: DynaSim-2D-APK
echo           path: android/app/build/outputs/apk/debug/app-debug.apk
echo.
echo       - name: Disponibilizar AAB para Download
echo         uses: actions/upload-artifact@v4
echo         with:
echo           name: DynaSim-2D-GooglePlay-AAB
echo           path: android/app/build/outputs/bundle/release/app-release.aab
) > ".github\workflows\build-apk.yml"

echo.
echo ========================================================
echo Pastas e arquivos de configuracao criados com sucesso!
echo Agora salve o codigo HTML do simulador dentro da pasta:
echo www\index.html
echo ========================================================
pause
```