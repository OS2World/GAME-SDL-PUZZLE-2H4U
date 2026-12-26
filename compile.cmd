@echo off
rem compile.cmd - Build 2H4U with GCC under ArcaOS
rem
rem Requires SDL3 (see makefile.os2, SDL3DIR).
rem   (no ANPM packages yet)
rem
rem Usage: compile.cmd

set EMXOMFLD_TYPE=WLINK
set EMXOMFLD_LINKER=wl.exe
set EMXOMFLD_PRELINK=0
set EMXOMFLD_SYSTEM=os2v2_pm
set UNIXROOT=C:
set PATH=C:\usr\bin;%PATH%
set C_INCLUDE_PATH=C:/usr/include;C:/usr/include/os2tk45
set LIBRARY_PATH=C:/usr/lib

make -f makefile.os2 clean
make -f makefile.os2 > compile.log 2>&1

echo.
echo Build complete. See compile.log for details.