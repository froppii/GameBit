@echo off
Rem ########################################################
: SETENV
echo ****Select of CR-Exporter*****
echo -------------------------------------------------------
echo  1. CR-5000 Component Manager
echo  2. CR-8000 Component Editor
echo -------------------------------------------------------
set /p crenv="Select Exporter: %crenv%"
echo.
if "%crenv%"=="1" goto SETCR5
if "%crenv%"=="2" (goto SETCR8) else goto ENVERR
Rem ######## CR-5000 #######################################
: SETCR5
mkdir CRSet prt=partconv.exe
Set pkg=pkgconv.exe
Set ftp=ftin.exe
Set symb=zdsain.exe
GoTo ASCII-IN
Rem ######## CR-8000 #######################################
: SETCR8
mkdir CR
FOR /F "TOKENS=1,2,*" %%A IN ('reg query "HKLM\SOFTWARE\Wow6432Node\ZUKEN" /v ZDGROOT') DO IF "%%A"=="ZDGROOT" SET GET_VALUE=%%C
Set prt=CEpartconv.exe
Set pkg=CEpkgconv.exe
Set ftp=CEftin.exe
Set symb=%GET_VALUE%\bin\Win64\zndgain.exe -s
GoTo ASCII-IN
: ASCII-IN
echo.
echo =======================================================
echo  Converting cdf to prt
%prt% -r TL1105BF160Q.cdf -o CR\TL1105BF160Q.prt -e TL1105BF160Q.cdf.err> log.txt
echo =======================================================
echo  Converting ftf to ftp
%ftp% -r TL1105BF160Q.ftf -o CR\TL1105BF160Q.ftp -e TL1105BF160Q.ftf.err> log.txt
echo =======================================================
echo  Converting pkf to pkg
%pkg% -r TL1105BF160Q.pkf -o CR\TL1105BF160Q.pkg -e TL1105BF160Q.pkf.err> log.txt
echo =======================================================
echo  Converting laf to smb
%symb% -o CR TL1105BF160Q_SECTION1.laf
pause
goto END
: END