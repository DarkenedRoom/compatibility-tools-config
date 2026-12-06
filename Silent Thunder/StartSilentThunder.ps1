# PowerShell script for starting Silent Thunder: A-10 Tank Killer 2
# Note: All paths are examples and should be changed as required

# Mount CD-ROM, clear any existing mounts first using & syntax 
& "C:\Program Files\DAEMON Tools Lite\DTCommandLine.exe" --remove_all
& "C:\Program Files\DAEMON Tools Lite\DTCommandLine.exe" -m -t "dt" -l "F" -p "E:\Games\Win\Silent Thunder setup\cd\SilentThunder.cue"

# Start Magpie, run as Administrator
Start-Process -FilePath "E:\Games\Win\Silent Thunder setup\tools\Magpie\Magpie.exe" -Verb RunAs -WindowStyle Minimized

# Enable HidHide
& "C:\Program Files\Nefarius Software Solutions\HidHide\x64\HidHideCLI.exe" --cloak-on

# Enable vJoy, run as Administrator
Start-Process -Wait "C:\Program Files\vJoy\x64\vJoyConfig.exe" -ArgumentList "Enable on" -Verb RunAs
Start-Process -Wait "C:\Program Files\vJoy\x64\vJoyConfig.exe" -ArgumentList "1 -f -a X Y Z Rz -b 4 -p 1" -Verb RunAs

# Enable Joystick Gremlin
Start-Process -FilePath "D:\Games\Joystick.Gremlin\joystick_gremlin.exe" -ArgumentList '--start-minimized --enable --profile "E:\Games\Win\Silent Thunder setup\conf\SilentThunder.xml"'
Start-Sleep -Seconds 5

# Select a preferred device in joy.cpl
Start-Process -Wait "joy.cpl"
