rem MSVC 14.52's profile runtime expects format 11, but Clang 22 emits format 10.
for /d %%v in ("%VCINSTALLDIR%Tools\MSVC\14.44.*") do copy "%%v\lib\%VSCMD_ARG_TGT_ARCH%\clang_rt.profile-*.lib" "%~dp0"
set "LIB=%~dp0;%LIB%"
if "%VSCMD_ARG_TGT_ARCH%"=="x86" (
    set "_CL_=%_CL_% -m32"
    copy "%~dp0clang_rt.profile-i386.lib" "%~dp0clang_rt.profile.lib"
)
set "PHP_CLANG_PGO=--with-toolset=clang"
set "CFLAGS= %CFLAGS% "
set "CFLAGS=%CFLAGS: /WX = %"
rem Let FastCGI flush its profile after the SDK's 12 requests per training scenario.
set "PHP_FCGI_MAX_REQUESTS=12"
