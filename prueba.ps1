#        
#function Test-IsAdmin {
#    $currentUser = [Security.Principal.WindowsIdentity]::GetCurrent()
#    $principal = New-Object Security.Principal.WindowsPrincipal($currentUser)
#    return $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
#}
#if (Test-IsAdmin -eq false) {
#    Write-Host "Ejecute powershell con persmisos de administrador"
#}
#else {
#    $extensionId = "idgpnmonknjnojddfkpgkljpfnnfcklj"
#    #$crx = "$extensionId;https://clients2.google.com/service/update2/crx"
#    $regKey = "HKLM:\SOFTWARE\Policies\Google\Chrome\ExtensionInstallForcelist"
#    Write-Host "
#            NAME: ModHeader 
#            Extension Id: $extensionId"
#
#    $exists = Get-ItemProperty -Path $regKey | ForEach-Object { $_.PSObject.Properties.Value } | Where-Object { $_ -like "$extensionId*" }
#            
#    if ($exists) {
#        Write-Host "La extension ya se encuentra instalada"
#    }
#    else {
#                
#        New-ItemProperty -Path $regKey -PropertyType string
#    }
#}
#get-childitem C:\Users\Lenovo\AppData\Local\Google\Chrome\"User Data"\Default\Extensions
#$chromeProfilePath = "$env:LOCALAPPDATA\Google\Chrome\User Data\Default\Local Extension Settings\"
#Copy-Item -Path "C:\Users\Lenovo\Videos\PS\idgpnmonknjnojddfkpgkljpfnnfcklj" -Destination "C:\Users\Lenovo\Music" -Recurse -Force
#Copy-Item -Path "C:\Users\Lenovo\Videos\PS\idgpnmonknjnojddfkpgkljpfnnfcklj" -Destination "C:\Users\Lenovo\AppData\Local\Google\Chrome\User Data\Default\Local Extension Settings" -Recurse -Force                    
#Start-Process chrome --new-window
#Start-Sleep -Seconds 5
#$c = Get-Process -Name "chrome"
#Stop-Process -InputObject $c
#Get-Process | Where-Object { $_.HasExited }

#Copy-Item -Path .\idgpnmonknjnojddfkpgkljpfnnfcklj -Destination "C:\Users\Lenovo\AppData\Local\Google\Chrome\User Data\Default\Local Extension Settings\borrar" -Recurse -Force 
#$localappdata = $env:LOCALAPPDATA

#Get-ChildItem -Path "$localappdata\Google\Chrome\User Data\Default\Local Extension Settings"
Start-Process chrome
Start-Sleep -Seconds 5
start-Process "chrome.exe" "chrome-extension://idgpnmonknjnojddfkpgkljpfnnfcklj/src/app_v1.html?product=ModHeader&version=7.0.12&browser=chrome"