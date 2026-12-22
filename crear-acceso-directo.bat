@echo off
powershell -NoProfile -Command "$s=(New-Object -ComObject WScript.Shell).CreateShortcut([Environment]::GetFolderPath('Desktop')+'\THE GOLDEN SOCK.lnk');$s.TargetPath='%~dp0Jugar.bat';$s.IconLocation='%~dp0icon.ico';$s.WorkingDirectory='%~dp0';$s.WindowStyle=7;$s.Save()"
echo Acceso directo creado en el escritorio.
pause
