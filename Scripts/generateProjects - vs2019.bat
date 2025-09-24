@echo off
pushd %~dp0\..\
call Dependencies\Premake\premake5.exe vs2019
popd
PAUSE