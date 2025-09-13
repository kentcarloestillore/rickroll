$script = @"
Add-Type -AssemblyName System.Windows.Forms

Start-Sleep -Seconds 2  # Prepare time

# Open Start menu with Ctrl+Esc
[System.Windows.Forms.SendKeys]::SendWait('^{ESC}')
Start-Sleep -Milliseconds 500

# Type 'cmd' and press Enter
[System.Windows.Forms.SendKeys]::SendWait('cmd{ENTER}')

Start-Sleep -Seconds 1

# Type the curl command and press Enter
[System.Windows.Forms.SendKeys]::SendWait('curl ascii.live/rick{ENTER}')
"@

Invoke-Expression $script
