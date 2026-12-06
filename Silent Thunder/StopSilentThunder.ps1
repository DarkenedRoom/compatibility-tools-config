# PowerShell script for stopping Silent Thunder: A-10 Tank Killer 2
# Note: All paths are examples and should be changed as required

# Stop Joystick Gremlin
Stop-Process -Name "joystick_gremlin"

# Reset and stop vJoy
Start-Process -Wait "C:\Program Files\vJoy\x64\vJoyConfig.exe" -ArgumentList "-r" -Verb RunAs
Start-Process -Wait "C:\Program Files\vJoy\x64\vJoyConfig.exe" -ArgumentList "Enable off" -Verb RunAs

# Disable HidHide
& "C:\Program Files\Nefarius Software Solutions\HidHide\x64\HidHideCLI.exe" --cloak-off

# Stop Magpie, when running as Administraor
(Get-WmiObject -Class Win32_Process -Filter "name = 'Magpie.exe'").Terminate()

# Remove CD-ROM mount
& "C:\Program Files\DAEMON Tools Lite\DTCommandLine.exe" --remove_all
