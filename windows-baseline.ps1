#allow input from local network
Set-NetFirewallProfile -Profile Private -Enabled False -ErrorAction Stop

#enable rdp connections
Set-ItemProperty -Path "HKLM:\System\CurrentControlSet\Control\Terminal Server" -Name "fDenyTSConnections" -Value 0
Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Terminal Server\WinStations\RDP-Tcp" -Name "UserAuthentication" -Value 1
Enable-NetFirewallRule -DisplayGroup 'Remote Desktop' -ErrorAction Stop