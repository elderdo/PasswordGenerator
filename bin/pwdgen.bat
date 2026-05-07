:: pwdgen.bat
:: Author: Douglas S. Elder
:: Date: 06/11/2019
:: Desc: Run the password generation Perl utility: pwdgen.pl
:: and generate a password for the specified 
:: TEMPLATE. 
@echo off
setlocal enabledelayedexpansion
set PERL_HOME=%SystemDrive%%HOMEPATH%\Documents\perl
set PWDGEN_HoME=%PERL_HOME%\PasswordGenerator
set PWDGEN=%PWDGEN_HOME%\script\pwdgen.pl
set TEMPLATE=
set TEMPLATE_DEFAULT=allLLnVncvnaCnlv
set COUNT=
set COUNT_DEFAULT=1
:loop
if "%1"=="-c" goto setCount
if "%1"=="-d" goto setDebug
if "%1"=="-h" goto Usage
if "%1"=="-t" goto setTEMPLATE
if not "%1"=="" goto Usage
if "%TEMPLATE%"=="" SET TEMPLATE=%TEMPLATE_DEFAULT%
if "%COUNT%"== "" SET COUNT=%COUNT_DEFAULT%
for /F "tokens=* USEBACKQ" %%F in (`%PWDGEN% %TEMPLATE% %COUNT%`) DO (
  SET var=%%F
  echo !var!
  :: echo | set /p dummyVar=!var! <-- removes carriage return and newline char
  echo | set /p dummyVar=!var! | sed 's/ *$//' | clip
)
pause
goto:eof

:Usage
shift
echo.
echo.pwdgen [ -h -c num -t TEMPLATE ]
echo.where -h prints this message
echo.      -c num where num is the number of passwords .i.e the count passed pwdgen.pl defaults to %COUNT_DEFAULT%
echo.      -t TEMPLATE is the template passed to pwdgen.pl defaults to %TEMPLATE_DEFAULT%
echo.
%PWDGEN%
goto:eof

:setTEMPLATE
shift
set TEMPLATE="%1"
shift
goto loop

:setCount
shift
set COUNT=%1
shift
goto loop

:setDebug
shift
@echo on
goto loop


endlocal
