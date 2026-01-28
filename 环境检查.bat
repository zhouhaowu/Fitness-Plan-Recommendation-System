@echo off
chcp 65001
echo ========================================
echo FedRAP 环境检查工具
echo ========================================
echo.

set ALL_OK=1

echo [1/3] 检查 Java (JDK)...
where java >nul 2>nul
if %errorlevel% equ 0 (
    echo     [✓] Java 已安装
    java -version 2>&1 | findstr /C:"version" 
) else (
    echo     [✗] Java 未安装
    echo         下载地址: https://adoptium.net/
    echo         推荐版本: JDK 17 LTS
    set ALL_OK=0
)
echo.

echo [2/3] 检查 Maven (可选 - 可使用 Maven Wrapper 代替)...
where mvn >nul 2>nul
if %errorlevel% equ 0 (
    echo     [✓] Maven 已安装
    mvn -v 2>&1 | findstr /C:"Apache Maven"
) else (
    if exist "backend-java\mvnw.cmd" (
        echo     [✓] Maven Wrapper 已配置 (无需安装 Maven)
    ) else (
        echo     [!] Maven 未安装
        echo         解决方案1 (推荐): 运行 "安装Maven-Wrapper.bat"
        echo         解决方案2: 下载 Maven - https://maven.apache.org/
        echo         说明: Maven Wrapper 可替代 Maven，无需全局安装
    )
)
echo.

echo [3/3] 检查 Node.js...
where node >nul 2>nul
if %errorlevel% equ 0 (
    echo     [✓] Node.js 已安装
    node -v
    npm -v
) else (
    echo     [✗] Node.js 未安装
    echo         下载地址: https://nodejs.org/
    echo         推荐版本: 18.x LTS 或 20.x LTS
    set ALL_OK=0
)
echo.

echo ========================================
echo 检查结果
echo ========================================
if %ALL_OK% equ 1 (
    echo [✓] 所有必需环境已就绪！
    echo.
    echo 您可以：
    echo 1. 运行 "启动后端-Java.bat" 启动后端
    echo 2. 运行 "启动前端-Vue.bat" 启动前端
) else (
    echo [!] 部分环境缺失，请按照上述提示安装
    echo.
    echo 最低要求：
    echo - Java (必需)
    echo - Maven Wrapper 或 Maven (二选一)
    echo - Node.js (必需)
)
echo.
echo ========================================

pause
