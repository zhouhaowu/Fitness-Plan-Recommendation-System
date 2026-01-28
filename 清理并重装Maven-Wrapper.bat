@echo off
chcp 65001
echo ========================================
echo 清理并重新安装 Maven Wrapper
echo ========================================
echo.

cd /d "%~dp0backend-java"

REM 删除旧的 Maven Wrapper 文件
if exist ".mvn" (
    echo 删除旧的 Maven Wrapper 文件...
    rmdir /s /q .mvn 2>nul
)
if exist "mvnw.cmd" (
    del /f /q mvnw.cmd 2>nul
)
if exist "mvnw" (
    del /f /q mvnw 2>nul
)

echo.
echo 使用官方 Maven Wrapper Plugin 安装...
echo.

REM 检查是否安装了 Maven
where mvn >nul 2>nul
if %errorlevel% neq 0 (
    echo [错误] 需要先安装 Maven 才能安装 Maven Wrapper
    echo.
    echo 或者手动下载项目依赖：
    echo 1. 安装 Maven: https://maven.apache.org/download.cgi
    echo 2. 运行此脚本安装 Maven Wrapper
    echo.
    pause
    exit /b 1
)

echo 使用 Maven 安装 Wrapper...
mvn -N wrapper:wrapper -Dmaven=3.9.5

if %errorlevel% equ 0 (
    echo.
    echo ========================================
    echo Maven Wrapper 安装成功！
    echo ========================================
    echo.
    echo 现在可以运行 "启动后端-Java.bat" 启动后端了
) else (
    echo.
    echo [错误] Maven Wrapper 安装失败
    echo 请检查网络连接或 Maven 配置
)

echo.
pause
