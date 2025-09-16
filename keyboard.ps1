$script = @"
Add-Type -AssemblyName System.Windows.Forms

Start-Sleep -Seconds 2  # Prepare time

# Open Start menu with Ctrl+Esc
[System.Windows.Forms.SendKeys]::SendWait('^{ESC}')
Start-Sleep -Milliseconds 500

# Type 'cmd' and press Enter
[System.Windows.Forms.SendKeys]::SendWait('PowerShell{ENTER}')

Start-Sleep -Seconds 1

# Type the curl command and press Enter
[System.Windows.Forms.SendKeys]::SendWait('Start-Process "https://www.youtube.com/watch?v=dQw4w9WgXcQ"{ENTER}')
"@

Invoke-Expression $script
