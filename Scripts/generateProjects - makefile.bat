@echo off
pushd %~dp0\..\
call Dependencies\Premake\premake5.exe gmake2
popd
PAUSE