@echo off
title Network Optimizer and Reset
echo ==========================================
echo Resetting local network configurations...
echo ==========================================

echo.
echo 1. Releasing current IP address...
ipconfig /release >nul

echo 2. Flushing DNS cache...
ipconfig /flushdns >nul

echo 3. Renewing IP address...
ipconfig /renew >nul

echo 4. Resetting Windows Socket API (Winsock)...
netsh winsock reset >nul

echo 5. Resetting TCP/IP stack...
netsh int ip reset >nul

echo.
echo ==========================================
echo Done! Please restart your computer for the 
echo changes to take full effect.
echo ==========================================
pause