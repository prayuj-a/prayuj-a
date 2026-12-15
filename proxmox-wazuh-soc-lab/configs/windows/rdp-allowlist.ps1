# Run in PowerShell as Administrator on the Windows VM.
# Allows RDP (TCP 3389) only from the Kali host, 10.10.10.50.

# 1. Turn RDP on
Set-ItemProperty 'HKLM:\System\CurrentControlSet\Control\Terminal Server' -Name fDenyTSConnections -Value 0

# 2. Disable the built-in rules (they allow RDP from any address)
Disable-NetFirewallRule -DisplayGroup "Remote Desktop"

# 3. Allow RDP only from Kali
New-NetFirewallRule -DisplayName "RDP from Kali only" -Direction Inbound -Protocol TCP -LocalPort 3389 -RemoteAddress 10.10.10.50 -Action Allow -Profile Any

# 4. Verify: RemoteAddress must show 10.10.10.50
Get-NetFirewallRule -DisplayName "RDP from Kali only" | Get-NetFirewallAddressFilter
