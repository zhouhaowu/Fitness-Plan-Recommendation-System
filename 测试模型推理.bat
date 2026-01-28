@echo off
chcp 65001 >nul
echo.
echo ========================================
echo 测试FedRAP模型推理
echo ========================================
echo.

set "USER_PROFILE={\"age\":25,\"weight\":70,\"height\":175,\"bmi\":22.9,\"heartRate\":75,\"fitnessLevel\":0.6,\"goalWeightLoss\":0.5,\"goalMuscleGain\":0.3,\"goalEndurance\":0.2,\"goalFlexibility\":0.1,\"experienceYears\":2,\"weeklyFrequency\":4,\"avgSessionDuration\":60}"

echo 测试用户资料: %USER_PROFILE%
echo.
echo 调用模型推理（使用py39环境）...
echo.

conda activate py39 && python model_inference.py "%USER_PROFILE%" 10

echo.
echo ========================================
echo 测试完成
echo ========================================
pause
