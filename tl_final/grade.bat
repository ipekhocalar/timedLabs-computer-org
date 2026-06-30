@echo off
set imageName="gtcs2110/finalexam-spring24-version2:latest-asm"

docker container ps > nul 2>&1
if "%errorlevel%" neq "0" (
    echo ERROR: Docker not found. Ensure that Docker is installed and is running before running this script. Refer to the CS 2110 Docker Guide.
    PAUSE
    exit /b 1
)

echo Attempting to pull down most recent image of %imageName%...
docker pull %imageName%
if "%errorlevel%" neq "0" (
    echo WARNING: Unable to pull down the most recent image of %imageName%
)

set curDir=%cd%

docker run --rm -i -v "%curDir%:/autograder/submission/" %imageName% "//autograder/run_local"
PAUSE
