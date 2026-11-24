@echo off
setlocal
set SCRIPT_AES256_ENCRYPTION_KEY=bdd83931654cb9c4de5dce59c0f0cd2948e936c0e94df72877c8a4408079030f

cd /d "G:\WRepos\Godot"

echo Building Editor...
scons platform=windows target=editor -j8
if errorlevel 1 exit /b 1

echo Building Windows Debug Template...
scons platform=windows target=template_debug arch=x86_64 -j8
if errorlevel 1 exit /b 1

echo Building Windows Release Template...
scons platform=windows target=template_release arch=x86_64 -j8
if errorlevel 1 exit /b 1

echo Building Web Debug Template...
scons platform=web target=template_debug javascript_eval=no threads=no -j8
if errorlevel 1 exit /b 1

echo Building Web Release Template...
scons platform=web target=template_release javascript_eval=no threads=no -j8
if errorlevel 1 exit /b 1

echo.
echo BUILDS COMPLETED