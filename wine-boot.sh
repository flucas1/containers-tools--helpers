#!/usr/bin/env sh

set -e
set -x

HELPERSPATH="/helpers"
WINEATOMIC="/wine-atomic.sh"

#https://github.com/Winetricks/winetricks/issues/1525

echo "The WINEDEBUG is '${WINEDEBUG}'"
echo "The WINEPREFIX is '${WINEPREFIX}'"
echo "The WINEARCH is '${WINEARCH}'"
echo "The WINEDLLOVERRIDES is '${WINEDLLOVERRIDES}'"
echo "The LC_ALL is '${LC_ALL}'"
echo "The DBUS_FATAL_WARNINGS is '${DBUS_FATAL_WARNINGS}'"

if dpkg -s wine > /dev/null 2>&1 ; then
  WINEBOOTBINARY="wineboot-stable"
else
  WINEBOOTBINARY="wineboot"
fi

LIBGL_ALWAYS_SOFTWARE=1 timeout 300s xvfb-run -a $WINEBOOTBINARY --init

$WINEATOMIC reg delete "HKLM\\System\\CurrentControlSet\\Services\\winebth" /f

#$WINEATOMIC reg add "HKCU\\Software\\Wine\\Drivers" /v Graphics /t REG_SZ /d "" /f
$WINEATOMIC reg add "HKCU\\Software\\Wine\\X11 Driver" /v UseXRandR /t REG_SZ /d Y /f
$WINEATOMIC reg add "HKCU\\Software\\Wine\\X11 Driver" /v UseXVidMode /t REG_SZ /d N /f
$WINEATOMIC reg add "HKLM\\Software\\Microsoft\\Windows NT\\CurrentVersion\\AeDebug" /v Auto /t REG_DWORD /d 1 /f
$WINEATOMIC reg add "HKLM\\Software\\Microsoft\\Windows NT\\CurrentVersion\\AeDebug" /v Debugger /t REG_SZ /d "winedbg --auto %ld %ld" /f
$WINEATOMIC reg add "HKCU\\Software\\Wine\\WineDbg" /v BreakOnFirstChance /t REG_DWORD /d 0 /f
$WINEATOMIC reg add "HKCU\\Software\\Wine\\WineDbg" /v ShowCrashDialog /t REG_DWORD /d 0 /f
$WINEATOMIC reg add "HKCU\\Software\\Wine\\Explorer" /v Desktops /t REG_SZ /d 1024x768 /f
$WINEATOMIC reg add "HKCU\\Software\\Microsoft\\Avalon.Graphics" /v DisableHWAcceleration /t REG_DWORD /d 1 /f
$WINEATOMIC reg add "HKLM\\Software\\Microsoft\\Windows\\CurrentVersion\\Policies\\System" /v EnableLUA /t REG_DWORD /d 0 /f
$WINEATOMIC reg add "HKLM\\SYSTEM\\CurrentControlSet\\Control\\SecurityProviders\\SCHANNEL\\Protocols\\TLS 1.3\\Client" /v Enabled /t REG_DWORD /d 1 /f
$WINEATOMIC reg add "HKLM\\SYSTEM\\CurrentControlSet\\Control\\SecurityProviders\\SCHANNEL\\Protocols\\TLS 1.3\\Client" /v DisabledByDefault /t REG_DWORD /d 0 /f

$WINEATOMIC uninstaller --list

WINVER="$(${HELPERSPATH}/wine-getver.sh)"
[ "${WINVER}" != "" ]
echo "the first saved WINVER is ${WINVER}"

${HELPERSPATH}/wine-setver.sh "${WINVER}"

WINVER="$(${HELPERSPATH}/wine-getver.sh)"
[ "${WINVER}" != "" ]
echo "the second saved WINVER is ${WINVER}"
