@echo off
title 社区独居老人关怀服务管理系统
cd /d "%~dp0"

if not exist "jre\bin\java.exe" (
  echo [错误] 缺少 jre 目录，请勿单独拷贝 jar 文件
  pause & exit /b 1
)
if not exist "elderly-care.jar" (
  echo [错误] 缺少 elderly-care.jar
  pause & exit /b 1
)

echo.
echo   ============================================
echo      社区独居老人关怀服务管理系统
echo   ============================================
echo   正在启动，首次启动需要 10-20 秒，请稍候...
echo.

start "" /min "jre\bin\java.exe" -jar "elderly-care.jar" --spring.profiles.active=portable

powershell -NoProfile -Command "$u='http://127.0.0.1:8080/'; for($i=0;$i -lt 90;$i++){ try{ $r=Invoke-WebRequest -Uri $u -UseBasicParsing -TimeoutSec 2; if($r.StatusCode -eq 200){ break } }catch{}; Start-Sleep -Milliseconds 500 }; Start-Process $u"

echo   已为你打开浏览器。若没打开，请手动访问：http://127.0.0.1:8080/
echo.
timeout /t 5 >nul
exit
