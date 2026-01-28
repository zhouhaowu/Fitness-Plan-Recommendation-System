@echo off
chcp 65001 >nul
echo.
echo ========================================
echo 清理项目 - 删除编译输出和缓存
echo ========================================
echo.
echo 此脚本将删除可重新生成的文件：
echo   - Java编译输出 (target/)
echo   - Node模块 (node_modules/)
echo   - Python缓存 (__pycache__/)
echo   - 前端构建输出 (dist/)
echo.
echo 这些文件可以重新生成，不会丢失代码。
echo.
pause
echo.

echo [1/4] 清理Java编译输出...
if exist "backend-java\target" (
    rmdir /s /q "backend-java\target"
    echo   ✓ 已删除 backend-java\target\
) else (
    echo   - backend-java\target\ 不存在
)

echo.
echo [2/4] 清理Node模块...
if exist "frontend-vue\node_modules" (
    rmdir /s /q "frontend-vue\node_modules"
    echo   ✓ 已删除 frontend-vue\node_modules\
) else (
    echo   - frontend-vue\node_modules\ 不存在
)

echo.
echo [3/4] 清理前端构建输出...
if exist "frontend-vue\dist" (
    rmdir /s /q "frontend-vue\dist"
    echo   ✓ 已删除 frontend-vue\dist\
) else (
    echo   - frontend-vue\dist\ 不存在
)

echo.
echo [4/4] 清理Python缓存...
for /d /r . %%d in (__pycache__) do @if exist "%%d" (
    rmdir /s /q "%%d"
    echo   ✓ 已删除 %%d
)

echo.
echo ========================================
echo 清理完成！
echo ========================================
echo.
echo 下次运行前需要：
echo   1. npm install (frontend-vue/)
echo   2. mvnw clean compile (backend-java/)
echo.
pause
