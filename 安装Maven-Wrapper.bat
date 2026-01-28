@echo off
chcp 65001
echo ========================================
echo 安装 Maven Wrapper
echo （这样您就不需要安装 Maven 了）
echo ========================================
echo.

cd /d "%~dp0backend-java"

REM 检查 Java 是否安装
where java >nul 2>nul
if %errorlevel% neq 0 (
    echo [错误] 未检测到 Java，请先安装 JDK 17
    echo 下载地址: https://adoptium.net/
    pause
    exit /b 1
)

echo 检测到 Java，正在下载 Maven Wrapper...
echo.

REM 创建 .mvn 目录
if not exist ".mvn\wrapper" mkdir .mvn\wrapper

REM 下载 Maven Wrapper JAR
echo 下载 maven-wrapper.jar...
powershell -Command "& {[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri 'https://repo.maven.apache.org/maven2/org/apache/maven/wrapper/maven-wrapper/3.2.0/maven-wrapper-3.2.0.jar' -OutFile '.mvn/wrapper/maven-wrapper.jar'}"

if %errorlevel% neq 0 (
    echo [错误] 下载失败，请检查网络连接
    pause
    exit /b 1
)

REM 创建 maven-wrapper.properties
(
echo distributionUrl=https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/3.9.5/apache-maven-3.9.5-bin.zip
echo wrapperUrl=https://repo.maven.apache.org/maven2/org/apache/maven/wrapper/maven-wrapper/3.2.0/maven-wrapper-3.2.0.jar
) > .mvn\wrapper\maven-wrapper.properties

REM 创建 mvnw.cmd
(
echo @REM
echo @REM Licensed to the Apache Software Foundation ^(ASF^) under one
echo @REM or more contributor license agreements.  See the NOTICE file
echo @REM distributed with this work for additional information
echo @REM regarding copyright ownership.  The ASF licenses this file
echo @REM to you under the Apache License, Version 2.0 ^(the
echo @REM "License"^); you may not use this file except in compliance
echo @REM with the License.  You may obtain a copy of the License at
echo @REM
echo @REM    https://www.apache.org/licenses/LICENSE-2.0
echo @REM
echo @REM Unless required by applicable law or agreed to in writing,
echo @REM software distributed under the License is distributed on an
echo @REM "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
echo @REM KIND, either express or implied.  See the License for the
echo @REM specific language governing permissions and limitations
echo @REM under the License.
echo @REM
echo.
echo @echo off
echo set MAVEN_CMD_LINE_ARGS=%%*
echo.
echo set WRAPPER_LAUNCHER=org.apache.maven.wrapper.MavenWrapperMain
echo.
echo set MAVEN_PROJECTBASEDIR=%%~dp0
echo IF NOT "%%MAVEN_PROJECTBASEDIR:~-1%%"=="\\" SET MAVEN_PROJECTBASEDIR=%%MAVEN_PROJECTBASEDIR%%\
echo.
echo set WRAPPER_JAR="%%MAVEN_PROJECTBASEDIR%%.mvn\wrapper\maven-wrapper.jar"
echo set WRAPPER_PROPERTIES="%%MAVEN_PROJECTBASEDIR%%.mvn\wrapper\maven-wrapper.properties"
echo.
echo if not exist %%WRAPPER_JAR%% ^(
echo     echo Error: %%WRAPPER_JAR%% not found!
echo     exit /b 1
echo ^)
echo.
echo if "%%JAVA_HOME%%"=="" ^(
echo     set JAVA_EXE=java
echo ^) else ^(
echo     set JAVA_EXE="%%JAVA_HOME%%\bin\java"
echo ^)
echo.
echo %%JAVA_EXE%% -cp %%WRAPPER_JAR%% "-Dmaven.multiModuleProjectDirectory=%%MAVEN_PROJECTBASEDIR%%" %%WRAPPER_LAUNCHER%% %%MAVEN_CMD_LINE_ARGS%%
) > mvnw.cmd

echo.
echo ========================================
echo Maven Wrapper 安装成功！
echo ========================================
echo.
echo 现在您可以运行 "启动后端-Java.bat" 启动后端了
echo.
pause
