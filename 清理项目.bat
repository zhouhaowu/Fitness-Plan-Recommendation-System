@echo off
chcp 65001 >nul
echo.
echo ========================================
echo 完整清理项目 - 删除不必要文件
echo ========================================
echo.
echo ⚠ 警告：此操作将删除以下内容 ⚠
echo.
echo   [旧版应用]
echo   - backend/ (Flask后端)
echo   - frontend/ (HTML前端)
echo.
echo   [训练相关]
echo   - train.py, train_fitness.py
echo   - test_*.py
echo   - logs/
echo   - results/FedRAP/ (除best外的其他checkpoint)
echo.
echo   [临时文件]
echo   - __pycache__/
echo   - target/
echo   - node_modules/
echo   - dist/
echo.
echo   [数据文件]
echo   - datasets/fitness/*_normalized.csv
echo   - data_storage/ (用户数据)
echo   - backend-java/data/ (H2数据库)
echo.
set /p confirm="确认删除？(输入 YES 继续): "
if not "%confirm%"=="YES" (
    echo 已取消清理。
    pause
    exit /b
)

echo.
echo 开始清理...
echo.

echo [1/10] 删除旧版Flask后端...
if exist "backend" (
    rmdir /s /q "backend"
    echo   ✓ 已删除 backend\
)

echo [2/10] 删除旧版HTML前端...
if exist "frontend" (
    rmdir /s /q "frontend"
    echo   ✓ 已删除 frontend\
)

echo [3/10] 删除训练脚本...
del /q train.py train_fitness.py 2>nul
echo   ✓ 已删除训练脚本

echo [4/10] 删除测试脚本...
del /q test_*.py 2>nul
echo   ✓ 已删除测试脚本

echo [5/10] 删除训练日志...
if exist "logs" (
    rmdir /s /q "logs"
    echo   ✓ 已删除 logs\
)

echo [6/10] 删除多余checkpoint...
if exist "results\checkpoints\FedRAP\fitness" (
    for %%f in (results\checkpoints\FedRAP\fitness\[best]Epoch*.model) do (
        if not "%%~nxf"=="[best]Epoch10.model" (
            del /q "%%f"
            echo   ✓ 已删除 %%~nxf
        )
    )
)

echo [7/10] 删除归一化数据...
del /q "datasets\fitness\*_normalized.csv" 2>nul
del /q "datasets\fitness\fitness_ratings.dat" 2>nul
echo   ✓ 已删除归一化数据

echo [8/10] 清理编译输出...
if exist "backend-java\target" rmdir /s /q "backend-java\target"
if exist "frontend-vue\node_modules" rmdir /s /q "frontend-vue\node_modules"
if exist "frontend-vue\dist" rmdir /s /q "frontend-vue\dist"
echo   ✓ 已清理编译输出

echo [9/10] 清理Python缓存...
for /d /r . %%d in (__pycache__) do @if exist "%%d" rmdir /s /q "%%d" 2>nul
for /d /r . %%d in (*.pyc) do @if exist "%%d" del /q "%%d" 2>nul
echo   ✓ 已清理Python缓存

echo [10/10] 清理用户数据（可选）...
set /p clean_data="是否删除用户数据和历史？(输入 YES): "
if "%clean_data%"=="YES" (
    if exist "data_storage" rmdir /s /q "data_storage"
    if exist "backend-java\data" rmdir /s /q "backend-java\data"
    echo   ✓ 已清理用户数据
) else (
    echo   - 保留用户数据
)

echo.
echo ========================================
echo 清理完成！
echo ========================================
echo.
echo 项目已精简，保留核心文件。
echo.
echo 下次启动前需要：
echo   1. cd frontend-vue; npm install
echo   2. 启动后端-Java.bat
echo   3. 启动前端-Vue.bat
echo.
pause
